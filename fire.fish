#!/usr/bin/env fish
# fire thing

set old (stty -g)
stty -echo -icanon -isig min 0 time 0
clear
printf '\e[?25l'

awk -v size="$(stty size)" '
BEGIN {
    split(size, s, " ")
    tall = s[1] * 2   # x2 bc half blocks
    wide = s[2]

    # dark to bright
    colors[1] = "0;0;0 70;0;0 130;20;0 190;50;10 190;50;10"
    colors[2] = "0;0;0 120;0;0 180;40;0 230;80;0 255;170;30"
    colors[3] = "0;0;0 140;20;0 255;100;0 255;200;30 255;255;200"
    colors[4] = "0;0;0 30;0;90 20;50;200 0;150;255 150;230;255"
    colors[5] = "0;0;0 0;20;120 0;100;255 120;220;255 255;255;255"
    split("2.6 1.9 1.4 1.15 0.95", cool, " ")

    pow = 3
    split(colors[pow], col, " ")
    srand()
    cmd = "dd bs=1 count=1 2>/dev/null"

    while (1) {
        k = ""
        cmd | getline k
        close(cmd)
        if (k == "q" || k == "\003") break

        if ((k == ">" || k == ".") && pow < 5) pow++
        if ((k == "<" || k == ",") && pow > 1) pow--
        if (k == "p") paused = !paused
        if (k == "a") wind = 1
        if (k == "d") wind = -1
        if (k == "s") wind = 0
        split(colors[pow], col, " ")

        if (!paused) {
            for (x = 0; x < wide; x++) {
                fire[tall, x] = rand() < 0.55
                fire[tall+1, x] = fire[tall, x]   # needs 2 rows
            }

            for (y = 0; y < tall; y++) {
                for (x = 0; x < wide; x++) {
                    c = x + wind + wide
                    sum = fire[y+1, (c-1) % wide] + fire[y+1, c % wide] + fire[y+1, (c+1) % wide] + fire[y+2, c % wide]
                    new = sum / 4 - rand() * cool[pow] / tall
                    if (new < 0) new = 0
                    fire[y, x] = new
                }
            }
        }

        printf "\033[H"
        for (y = 0; y < tall; y += 2) {
            line = ""
            for (x = 0; x < wide; x++)
                line = line "\033[38;2;" pick(fire[y, x]) ";48;2;" pick(fire[y+1, x]) "m▀"
            if (y < tall - 2) line = line "\n"
            printf "%s", line
        }
        fflush()
    }
}

function pick(n) {
    n = int(n * 8) + 1   # 8 just looks ok
    if (n > 5) n = 5
    return col[n]
}
'

# fix terminal
stty $old
printf '\e[0m\e[?25h'

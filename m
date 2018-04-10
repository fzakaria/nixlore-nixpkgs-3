From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 18.03 unknown error 4094
Date: Tue, 10 Apr 2018 07:06:34 +0000
Message-ID: <38673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38673
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I tried to restore my boot section from a USB key with graphical 18.03 on it but I got disappointed by successive problems.

As advised on irc, I mounted /mnt & /mnt/boot, ran nixos-enter then nixos-rebuild boot but got this kind of error
![img_20180410_153652](https://user-images.githubusercontent.com/886074/38540604-74d9c70a-3cd7-11e8-856a-23109ee4bed6.jpg).
I decided to resort to nixos-install which produced the exact message in the screenshot.

I then tried the command (systemctl start display-manager) to start the graphical interface, X wouldn't launch because my screen is not appropriate (pretty standard `eizo screen`) ?! 
![img_20180410_141143](https://user-images.githubusercontent.com/886074/38541191-4c1edcae-3cd9-11e8-91eb-4693404a1e57.jpg)

Either I am uncredibly unlucky or there are some serious problems with 18.03 ? 

### Steps to reproduce
for me it was mounting my partitions on /mnt & /mnt/boot than running nixos-install

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38673

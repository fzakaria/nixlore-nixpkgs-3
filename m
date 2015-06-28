From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE auto mounting stopped working
Date: Sun, 28 Jun 2015 06:44:34 +0000
Message-ID: <1398.c116206940@nixpkgs.nixlore.dev>
In-Reply-To: <1398@nixpkgs.nixlore.dev>
References: <1398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1398#issuecomment-116206940
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Auto-mounting does not work for me, and this is important to me.

version: 15.06pre64030.e1af50c (Dingo)

My [nix config](https://github.com/andrewrk/dotfiles/blob/d4f2b5bd5e4254b6f37738815890a0e075c0f441/nixconfigs/configuration.nix). 

```
$ ps aux | grep udisk
andy      1194  0.0  0.0 370224  6500 ?        Sl   23:38   0:00 /nix/store/ny19ab5sz0x13a809kz61nr5y5wjmbbz-gvfs-1.22.2/libexec/gvfs-udisks2-volume-monitor
root      1197  0.0  0.0 351112  6812 ?        Ssl  23:38   0:00 /nix/store/4vzpbr7fi0p7h3qzg92s5xv4094jc1ql-udisks-2.1.4/lib/udisks2/udisksd --no-debug
andy      1834  0.0  0.0 112716  2272 pts/1    S+   23:43   0:00 grep --color=auto udisk
```

I followed the steps here: https://nixos.org/wiki/Xfce#Volume_mounting_does_not_work

Still does not work. Thunar has this on stderr when I plug in my android phone over USB:

```
thunar-volman: Unsupported USB device type "usb".
thunar-volman: Unsupported USB device type "(null)".
```

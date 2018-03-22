From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Thu, 22 Mar 2018 23:19:20 +0000
Message-ID: <37012.c375489079@nixpkgs.nixlore.dev>
In-Reply-To: <37012@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#issuecomment-375489079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37012&attempt_id=092be9ce-e4ce-4442-884f-9150bc4b94ec)

Attempted: girara, irssi, harfbuzz

Partial log (click to expand)
```
cannot build derivation '/nix/store/zhx4aa731p9wz5n8hxdj06r75iqj2gfs-pango-1.40.14.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/gdw0xzwdga11dcdq3yaz26ph9hvdiji4-texlive-core-big.bin-2017.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/qviw9hmjx06dzss135rbf4w1pd30fm13-at-spi2-atk-2.26.1.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/7s7iy6vvr7c26m0vqhxy81jcsy35dyz6-texlive-combined-2017.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gzjlnc2b4lvy08fxa4fbq3wk8qp7ivpa-dblatex-0.3.10.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/y5z8giwgpvvhp3rsbc1m3vird0bmav0s-gtk-doc-1.27.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/s1syck2l4mvqhdwi51xh2822h1ghsh97-gdk-pixbuf-2.36.11.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/ccnxs5akvaik8nlz7z4cgqvrw9h8b727-gtk+3-3.22.29.drv': 27 dependencies couldn't be built
cannot build derivation '/nix/store/0503i5jwb9i9azgj81zraksrms8m5vh5-girara-0.2.8.drv': 7 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0503i5jwb9i9azgj81zraksrms8m5vh5-girara-0.2.8.drv', '/nix/store/jmcj8fdhq2nny4x3v7qpvgkaj39yr3ii-harfbuzz-1.7.5.drv', '/nix/store/r5ybmawc013hq97lld1pva06l5mjbzzl-irssi-1.1.1.drv' failed
```

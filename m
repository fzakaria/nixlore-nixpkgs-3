From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome3 update
Date: Wed, 28 Mar 2018 14:50:43 +0000
Message-ID: <38001.c376915021@nixpkgs.nixlore.dev>
In-Reply-To: <38001@nixpkgs.nixlore.dev>
References: <38001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38001#issuecomment-376915021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38001&attempt_id=743c6d6d-a6ba-4b0a-ad6e-d7ec0f07583d)

Attempted: evince, gnome3.gnome-keyring, gnome3.gnome-themes-extra, gnome3.gpaste, gnome3.libgnome-games-support, gnome3.libgweather, orca, shotwell

Partial log (click to expand)
```
shrinking /nix/store/39v810a2c65d7mmid83hg2gwgqizqd0r-evince-3.28.0/lib/evince/4/backends/libcomicsdocument.so
shrinking /nix/store/39v810a2c65d7mmid83hg2gwgqizqd0r-evince-3.28.0/lib/evince/4/backends/libpsdocument.so
shrinking /nix/store/39v810a2c65d7mmid83hg2gwgqizqd0r-evince-3.28.0/lib/evince/4/backends/libdjvudocument.so
shrinking /nix/store/39v810a2c65d7mmid83hg2gwgqizqd0r-evince-3.28.0/libexec/.evinced-wrapped
gzipping man pages under /nix/store/39v810a2c65d7mmid83hg2gwgqizqd0r-evince-3.28.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/39v810a2c65d7mmid83hg2gwgqizqd0r-evince-3.28.0/lib  /nix/store/39v810a2c65d7mmid83hg2gwgqizqd0r-evince-3.28.0/libexec  /nix/store/39v810a2c65d7mmid83hg2gwgqizqd0r-evince-3.28.0/bin
patching script interpreter paths in /nix/store/39v810a2c65d7mmid83hg2gwgqizqd0r-evince-3.28.0
checking for references to /build in /nix/store/39v810a2c65d7mmid83hg2gwgqizqd0r-evince-3.28.0...
error: build of '/nix/store/51vg1yxanp4dbijdliz37j555kwb2adk-orca-3.28.0.drv', '/nix/store/pxpjj7q8mhqcpw8zwibxs2sbajnxprbg-gpaste-3.28.1.drv', '/nix/store/wsr8z5gs8zi7dc32wmcpbmliwdj95hk7-shotwell-0.28.1.drv' failed
```

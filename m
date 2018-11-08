From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcslib: 5.20 -> 6.2
Date: Thu, 08 Nov 2018 15:51:47 +0000
Message-ID: <49911.c437045265@nixpkgs.nixlore.dev>
In-Reply-To: <49911@nixpkgs.nixlore.dev>
References: <49911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49911#issuecomment-437045265
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49911&attempt_id=08281b2e-fb00-47e0-8a8e-be8580ad9bf7)

Attempted: wcslib

Partial log (click to expand)
```
if [ ! -d "/nix/store/b4mkh8kkf61x5ibv3r81gwf85xwjkb48-wcslib-6.2/lib/pkgconfig" ] ; then \
     /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -d -m 775 /nix/store/b4mkh8kkf61x5ibv3r81gwf85xwjkb48-wcslib-6.2/lib/pkgconfig ; \
   fi
/nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 444 wcslib.pc /nix/store/b4mkh8kkf61x5ibv3r81gwf85xwjkb48-wcslib-6.2/lib/pkgconfig/wcslib.pc
post-installation fixup
gzipping man pages under /nix/store/b4mkh8kkf61x5ibv3r81gwf85xwjkb48-wcslib-6.2/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b4mkh8kkf61x5ibv3r81gwf85xwjkb48-wcslib-6.2/lib  /nix/store/b4mkh8kkf61x5ibv3r81gwf85xwjkb48-wcslib-6.2/bin
patching script interpreter paths in /nix/store/b4mkh8kkf61x5ibv3r81gwf85xwjkb48-wcslib-6.2
/nix/store/b4mkh8kkf61x5ibv3r81gwf85xwjkb48-wcslib-6.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noti: fix darwin build
Date: Wed, 19 Sep 2018 07:31:34 +0000
Message-ID: <46877.c422689966@nixpkgs.nixlore.dev>
In-Reply-To: <46877@nixpkgs.nixlore.dev>
References: <46877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46877#issuecomment-422689966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46877&attempt_id=92f7b132-125e-4abd-a42e-74e2fb2ebbac)

Attempted: noti

Partial log (click to expand)
```
Removing empty /nix/store/n9c2b3s989x37jh8x6galxjji4mh3mhk-noti-3.1.0/share/ and (possibly) its parents
shrinking RPATHs of ELF executables and libraries in /nix/store/k2f8dcyyiz6nzbi50n910dm4b85765f5-noti-3.1.0-bin
shrinking /nix/store/k2f8dcyyiz6nzbi50n910dm4b85765f5-noti-3.1.0-bin/bin/noti
gzipping man pages under /nix/store/k2f8dcyyiz6nzbi50n910dm4b85765f5-noti-3.1.0-bin/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k2f8dcyyiz6nzbi50n910dm4b85765f5-noti-3.1.0-bin/bin
patching script interpreter paths in /nix/store/k2f8dcyyiz6nzbi50n910dm4b85765f5-noti-3.1.0-bin
checking for references to /build in /nix/store/k2f8dcyyiz6nzbi50n910dm4b85765f5-noti-3.1.0-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/k2f8dcyyiz6nzbi50n910dm4b85765f5-noti-3.1.0-bin
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fswatch: 1.12.0 -> 1.13.0
Date: Wed, 03 Oct 2018 20:08:20 +0000
Message-ID: <47800.c426782531@nixpkgs.nixlore.dev>
In-Reply-To: <47800@nixpkgs.nixlore.dev>
References: <47800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47800#issuecomment-426782531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47800&attempt_id=0c2827c5-6e11-40f2-bc27-8cacf04c1a79)

Attempted: fswatch

Partial log (click to expand)
```
 /nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/mkdir -p '/nix/store/jd2am19ynkga61368vz5dfgdlv5gck51-fswatch-1.13.0/share/man/man7'
 /nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/install -c -m 644 man/fswatch.7 '/nix/store/jd2am19ynkga61368vz5dfgdlv5gck51-fswatch-1.13.0/share/man/man7'
make[2]: Leaving directory '/private/tmp/nix-build-fswatch-1.13.0.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-fswatch-1.13.0.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/jd2am19ynkga61368vz5dfgdlv5gck51-fswatch-1.13.0/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jd2am19ynkga61368vz5dfgdlv5gck51-fswatch-1.13.0/lib  /nix/store/jd2am19ynkga61368vz5dfgdlv5gck51-fswatch-1.13.0/bin
patching script interpreter paths in /nix/store/jd2am19ynkga61368vz5dfgdlv5gck51-fswatch-1.13.0
/nix/store/jd2am19ynkga61368vz5dfgdlv5gck51-fswatch-1.13.0
```

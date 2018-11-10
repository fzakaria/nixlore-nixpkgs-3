From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.0.4 -> 2.0.5
Date: Sat, 10 Nov 2018 10:40:05 +0000
Message-ID: <50156.c437574645@nixpkgs.nixlore.dev>
In-Reply-To: <50156@nixpkgs.nixlore.dev>
References: <50156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50156#issuecomment-437574645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50156&attempt_id=9d1148a8-4c97-4c74-bba7-e6780824e5f5)

Attempted: cryptsetup

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b6w0w4wzrjgllhms0f3i855l09pc61ds-cryptsetup-2.0.5-dev/lib
patching script interpreter paths in /nix/store/b6w0w4wzrjgllhms0f3i855l09pc61ds-cryptsetup-2.0.5-dev
checking for references to /build in /nix/store/b6w0w4wzrjgllhms0f3i855l09pc61ds-cryptsetup-2.0.5-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/6z9501jgdcj4yidybx2zrxblyfaqx893-cryptsetup-2.0.5-man
gzipping man pages under /nix/store/6z9501jgdcj4yidybx2zrxblyfaqx893-cryptsetup-2.0.5-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6z9501jgdcj4yidybx2zrxblyfaqx893-cryptsetup-2.0.5-man
checking for references to /build in /nix/store/6z9501jgdcj4yidybx2zrxblyfaqx893-cryptsetup-2.0.5-man...
/nix/store/87dscdc468jwdd8wy3k470hv1kxi3scd-cryptsetup-2.0.5
```

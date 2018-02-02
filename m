From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gexiv2: re-enable bindings
Date: Fri, 02 Feb 2018 13:28:05 +0000
Message-ID: <34525.c362586093@nixpkgs.nixlore.dev>
In-Reply-To: <34525@nixpkgs.nixlore.dev>
References: <34525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34525#issuecomment-362586093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34525&attempt_id=none)

Partial log (click to expand)
```
shrinking /nix/store/qfpz88p3kbllc84dgh5mx5l1hmg91npl-shotwell-0.27.2/lib/libshotwell-authenticator.so.0.27.2
shrinking /nix/store/qfpz88p3kbllc84dgh5mx5l1hmg91npl-shotwell-0.27.2/lib/libshotwell-plugin-common.so.0.27.2
shrinking /nix/store/qfpz88p3kbllc84dgh5mx5l1hmg91npl-shotwell-0.27.2/bin/.shotwell-wrapped
gzipping man pages under /nix/store/qfpz88p3kbllc84dgh5mx5l1hmg91npl-shotwell-0.27.2/share/man/
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qfpz88p3kbllc84dgh5mx5l1hmg91npl-shotwell-0.27.2/lib  /nix/store/qfpz88p3kbllc84dgh5mx5l1hmg91npl-shotwell-0.27.2/libexec  /nix/store/qfpz88p3kbllc84dgh5mx5l1hmg91npl-shotwell-0.27.2/bin
patching script interpreter paths in /nix/store/qfpz88p3kbllc84dgh5mx5l1hmg91npl-shotwell-0.27.2
/nix/store/qfpz88p3kbllc84dgh5mx5l1hmg91npl-shotwell-0.27.2/libexec/shotwell/.shotwell-settings-migrator-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/qfpz88p3kbllc84dgh5mx5l1hmg91npl-shotwell-0.27.2...
/nix/store/qfpz88p3kbllc84dgh5mx5l1hmg91npl-shotwell-0.27.2
```

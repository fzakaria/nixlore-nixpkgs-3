From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengrok: 0.12.5 -> 1.0
Date: Fri, 09 Mar 2018 13:02:16 +0000
Message-ID: <36639.c371806361@nixpkgs.nixlore.dev>
In-Reply-To: <36639@nixpkgs.nixlore.dev>
References: <36639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36639#issuecomment-371806361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36639&attempt_id=67cecf32-a4b8-4450-95a2-6f84c3d00186)

Partial log (click to expand)
```
moving /nix/store/xn99pj8hwhhlmd5jfh4ivnklcwgnvpy8-opengrok-1.0/man to /nix/store/xn99pj8hwhhlmd5jfh4ivnklcwgnvpy8-opengrok-1.0/share/man
moving /nix/store/xn99pj8hwhhlmd5jfh4ivnklcwgnvpy8-opengrok-1.0/doc to /nix/store/xn99pj8hwhhlmd5jfh4ivnklcwgnvpy8-opengrok-1.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/xn99pj8hwhhlmd5jfh4ivnklcwgnvpy8-opengrok-1.0
gzipping man pages under /nix/store/xn99pj8hwhhlmd5jfh4ivnklcwgnvpy8-opengrok-1.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xn99pj8hwhhlmd5jfh4ivnklcwgnvpy8-opengrok-1.0/lib  /nix/store/xn99pj8hwhhlmd5jfh4ivnklcwgnvpy8-opengrok-1.0/bin 
patching script interpreter paths in /nix/store/xn99pj8hwhhlmd5jfh4ivnklcwgnvpy8-opengrok-1.0
/nix/store/xn99pj8hwhhlmd5jfh4ivnklcwgnvpy8-opengrok-1.0/bin/.OpenGrok-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-opengrok-1.0.drv-0 in /nix/store/xn99pj8hwhhlmd5jfh4ivnklcwgnvpy8-opengrok-1.0...
/nix/store/xn99pj8hwhhlmd5jfh4ivnklcwgnvpy8-opengrok-1.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.8 -> 2.6.9
Date: Thu, 20 Sep 2018 17:21:11 +0000
Message-ID: <47015.c423264932@nixpkgs.nixlore.dev>
In-Reply-To: <47015@nixpkgs.nixlore.dev>
References: <47015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47015#issuecomment-423264932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47015&attempt_id=385ecf61-ae5b-408f-a5c2-98e959091923)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l09kzxz8hx3yfazwaiqybg1pljvjja7r-lynis-2.6.9
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l09kzxz8hx3yfazwaiqybg1pljvjja7r-lynis-2.6.9/bin
patching script interpreter paths in /nix/store/l09kzxz8hx3yfazwaiqybg1pljvjja7r-lynis-2.6.9
/nix/store/l09kzxz8hx3yfazwaiqybg1pljvjja7r-lynis-2.6.9/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/l09kzxz8hx3yfazwaiqybg1pljvjja7r-lynis-2.6.9...
/nix/store/l09kzxz8hx3yfazwaiqybg1pljvjja7r-lynis-2.6.9
```

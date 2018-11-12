From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonota: init at 2018-10-07
Date: Mon, 12 Nov 2018 08:01:51 +0000
Message-ID: <50257.c437789483@nixpkgs.nixlore.dev>
In-Reply-To: <50257@nixpkgs.nixlore.dev>
References: <50257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50257#issuecomment-437789483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50257&attempt_id=5c806bfb-d568-4463-9f68-e1cfcff1f4c7)

Attempted: sonota

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m1varz5jnz6s82xpz4yr2457brmrxgz7-sonota-20181007
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m1varz5jnz6s82xpz4yr2457brmrxgz7-sonota-20181007/bin
patching script interpreter paths in /nix/store/m1varz5jnz6s82xpz4yr2457brmrxgz7-sonota-20181007
/nix/store/m1varz5jnz6s82xpz4yr2457brmrxgz7-sonota-20181007/bin/sonota: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/m1varz5jnz6s82xpz4yr2457brmrxgz7-sonota-20181007...
wrapping `/nix/store/m1varz5jnz6s82xpz4yr2457brmrxgz7-sonota-20181007/bin/sonota'...
/nix/store/m1varz5jnz6s82xpz4yr2457brmrxgz7-sonota-20181007
```

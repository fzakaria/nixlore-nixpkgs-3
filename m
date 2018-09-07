From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.10
Date: Fri, 07 Sep 2018 15:06:01 +0000
Message-ID: <46319.c419469152@nixpkgs.nixlore.dev>
In-Reply-To: <46319@nixpkgs.nixlore.dev>
References: <46319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46319#issuecomment-419469152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46319&attempt_id=21056661-51eb-41fd-addf-8c2c508b49ae)

Attempted: sbcl

Partial log (click to expand)
```
 man /nix/store/whqpwxw4xvqwbzcfbnaj5ijramhrm27w-sbcl-1.4.10/share/man/man1/sbcl.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/whqpwxw4xvqwbzcfbnaj5ijramhrm27w-sbcl-1.4.10
shrinking /nix/store/whqpwxw4xvqwbzcfbnaj5ijramhrm27w-sbcl-1.4.10/bin/sbcl
gzipping man pages under /nix/store/whqpwxw4xvqwbzcfbnaj5ijramhrm27w-sbcl-1.4.10/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/whqpwxw4xvqwbzcfbnaj5ijramhrm27w-sbcl-1.4.10/lib  /nix/store/whqpwxw4xvqwbzcfbnaj5ijramhrm27w-sbcl-1.4.10/bin
patching script interpreter paths in /nix/store/whqpwxw4xvqwbzcfbnaj5ijramhrm27w-sbcl-1.4.10
checking for references to /build in /nix/store/whqpwxw4xvqwbzcfbnaj5ijramhrm27w-sbcl-1.4.10...
/nix/store/whqpwxw4xvqwbzcfbnaj5ijramhrm27w-sbcl-1.4.10
```

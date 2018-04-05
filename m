From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.9.1 -> 1.10
Date: Thu, 05 Apr 2018 01:17:05 +0000
Message-ID: <38445.c378792726@nixpkgs.nixlore.dev>
In-Reply-To: <38445@nixpkgs.nixlore.dev>
References: <38445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38445#issuecomment-378792726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38445&attempt_id=e6b6e0fa-c529-41cc-aec9-24dcb3fb4940)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ffidncjv7pqsnbf7ixhz6w8ffxy8fjip-kubernetes-1.10.0-man
checking for references to /build in /nix/store/ffidncjv7pqsnbf7ixhz6w8ffxy8fjip-kubernetes-1.10.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/513qksh2srrqamcjs433kzsyh8r599fp-kubernetes-1.10.0-pause
shrinking /nix/store/513qksh2srrqamcjs433kzsyh8r599fp-kubernetes-1.10.0-pause/bin/pause
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/513qksh2srrqamcjs433kzsyh8r599fp-kubernetes-1.10.0-pause/bin
patching script interpreter paths in /nix/store/513qksh2srrqamcjs433kzsyh8r599fp-kubernetes-1.10.0-pause
checking for references to /build in /nix/store/513qksh2srrqamcjs433kzsyh8r599fp-kubernetes-1.10.0-pause...
/nix/store/hfx0r8g5nifxbzvzn9yzbq93avdv8ga6-kubernetes-1.10.0
```

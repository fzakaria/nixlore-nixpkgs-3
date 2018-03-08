From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 2.9.3 -> 2.9.4
Date: Thu, 08 Mar 2018 22:13:04 +0000
Message-ID: <36573.c371642568@nixpkgs.nixlore.dev>
In-Reply-To: <36573@nixpkgs.nixlore.dev>
References: <36573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36573#issuecomment-371642568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36573&attempt_id=60dda79e-e8be-4b22-9055-f99e4562581c)

Partial log (click to expand)
```
gzipping man pages under /nix/store/iqx0vv7h29a7ybcn36f9mw04c76mpgvz-nano-2.9.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/iqx0vv7h29a7ybcn36f9mw04c76mpgvz-nano-2.9.4/bin 
patching script interpreter paths in /nix/store/iqx0vv7h29a7ybcn36f9mw04c76mpgvz-nano-2.9.4
checking for references to /tmp/nix-build-nano-2.9.4.drv-0 in /nix/store/iqx0vv7h29a7ybcn36f9mw04c76mpgvz-nano-2.9.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/64v4w5x6iapr0hxc6mdc5f827x26llv6-nano-2.9.4-info
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/64v4w5x6iapr0hxc6mdc5f827x26llv6-nano-2.9.4-info
checking for references to /tmp/nix-build-nano-2.9.4.drv-0 in /nix/store/64v4w5x6iapr0hxc6mdc5f827x26llv6-nano-2.9.4-info...
/nix/store/iqx0vv7h29a7ybcn36f9mw04c76mpgvz-nano-2.9.4
```

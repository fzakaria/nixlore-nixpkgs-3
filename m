From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.34 -> 0.35
Date: Fri, 16 Feb 2018 13:57:07 +0000
Message-ID: <35038.c366241746@nixpkgs.nixlore.dev>
In-Reply-To: <35038@nixpkgs.nixlore.dev>
References: <35038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35038#issuecomment-366241746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35038&attempt_id=6c77f9d4-54b8-4feb-9d1f-cffa80352334)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c2bgikdixpx7k6aypyrfpixr4ijpqxkc-spectre-meltdown-checker-0.35
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c2bgikdixpx7k6aypyrfpixr4ijpqxkc-spectre-meltdown-checker-0.35/lib  /nix/store/c2bgikdixpx7k6aypyrfpixr4ijpqxkc-spectre-meltdown-checker-0.35/bin
patching script interpreter paths in /nix/store/c2bgikdixpx7k6aypyrfpixr4ijpqxkc-spectre-meltdown-checker-0.35
/nix/store/c2bgikdixpx7k6aypyrfpixr4ijpqxkc-spectre-meltdown-checker-0.35/lib/spectre-meltdown-checker.sh: interpreter directive changed from " /bin/sh" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/c2bgikdixpx7k6aypyrfpixr4ijpqxkc-spectre-meltdown-checker-0.35...
/nix/store/c2bgikdixpx7k6aypyrfpixr4ijpqxkc-spectre-meltdown-checker-0.35
```

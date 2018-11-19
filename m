From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetail: 1.6.4 -> 1.6.5
Date: Mon, 19 Nov 2018 12:26:35 +0000
Message-ID: <50714.c439876363@nixpkgs.nixlore.dev>
In-Reply-To: <50714@nixpkgs.nixlore.dev>
References: <50714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50714#issuecomment-439876363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50714&attempt_id=0edb3dc5-b58b-4962-86aa-6b9b31215c92)

Attempted: kubetail

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9zq0gln68fbbz3x7hgajbmcgf127r06s-kubetail-1.6.5
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9zq0gln68fbbz3x7hgajbmcgf127r06s-kubetail-1.6.5/bin
patching script interpreter paths in /nix/store/9zq0gln68fbbz3x7hgajbmcgf127r06s-kubetail-1.6.5
/nix/store/9zq0gln68fbbz3x7hgajbmcgf127r06s-kubetail-1.6.5/bin/kubetail: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/9zq0gln68fbbz3x7hgajbmcgf127r06s-kubetail-1.6.5...
/nix/store/9zq0gln68fbbz3x7hgajbmcgf127r06s-kubetail-1.6.5
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tldr: add support for darwin
Date: Fri, 03 Aug 2018 04:46:24 +0000
Message-ID: <44384.c410143255@nixpkgs.nixlore.dev>
In-Reply-To: <44384@nixpkgs.nixlore.dev>
References: <44384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44384#issuecomment-410143255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44384&attempt_id=f65e2919-f3ba-42ce-a199-96d1fc9cc865)

Attempted: tldr

Partial log (click to expand)
```
install -d /nix/store/fxbj7mpbl9d38wsyp1h27jgdk5zjkz2z-tldr-1.3.0/bin
install ./tldr /nix/store/fxbj7mpbl9d38wsyp1h27jgdk5zjkz2z-tldr-1.3.0/bin
install -d /nix/store/fxbj7mpbl9d38wsyp1h27jgdk5zjkz2z-tldr-1.3.0/share/man/man1
install man/tldr.1 /nix/store/fxbj7mpbl9d38wsyp1h27jgdk5zjkz2z-tldr-1.3.0/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/fxbj7mpbl9d38wsyp1h27jgdk5zjkz2z-tldr-1.3.0/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fxbj7mpbl9d38wsyp1h27jgdk5zjkz2z-tldr-1.3.0/bin
patching script interpreter paths in /nix/store/fxbj7mpbl9d38wsyp1h27jgdk5zjkz2z-tldr-1.3.0
/nix/store/fxbj7mpbl9d38wsyp1h27jgdk5zjkz2z-tldr-1.3.0
```

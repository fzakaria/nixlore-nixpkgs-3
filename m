From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbuilder: 1.0.0 -> 1.0.1
Date: Fri, 17 Aug 2018 08:28:25 +0000
Message-ID: <45216.c413795648@nixpkgs.nixlore.dev>
In-Reply-To: <45216@nixpkgs.nixlore.dev>
References: <45216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45216#issuecomment-413795648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45216&attempt_id=fb8644a4-7086-46af-8deb-2e1b4789cc74)

Attempted: jbuilder

Partial log (click to expand)
```
installing
Processing file dune.install as dune.
post-installation fixup
moving /nix/store/ri5zba2mnjzd28clkcnzww1jq2k44zr3-jbuilder-1.0.1/man to /nix/store/ri5zba2mnjzd28clkcnzww1jq2k44zr3-jbuilder-1.0.1/share/man
moving /nix/store/ri5zba2mnjzd28clkcnzww1jq2k44zr3-jbuilder-1.0.1/doc to /nix/store/ri5zba2mnjzd28clkcnzww1jq2k44zr3-jbuilder-1.0.1/share/doc
gzipping man pages under /nix/store/ri5zba2mnjzd28clkcnzww1jq2k44zr3-jbuilder-1.0.1/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ri5zba2mnjzd28clkcnzww1jq2k44zr3-jbuilder-1.0.1/lib  /nix/store/ri5zba2mnjzd28clkcnzww1jq2k44zr3-jbuilder-1.0.1/bin
patching script interpreter paths in /nix/store/ri5zba2mnjzd28clkcnzww1jq2k44zr3-jbuilder-1.0.1
/nix/store/ri5zba2mnjzd28clkcnzww1jq2k44zr3-jbuilder-1.0.1
```

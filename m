From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccrypt: 1.10 -> 1.11
Date: Thu, 09 Aug 2018 02:12:29 +0000
Message-ID: <44794.c411614597@nixpkgs.nixlore.dev>
In-Reply-To: <44794@nixpkgs.nixlore.dev>
References: <44794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44794#issuecomment-411614597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44794&attempt_id=63abf5df-7e0e-4a9c-bc30-00a56142d61a)

Attempted: ccrypt

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-ccrypt-1.11.drv-0/ccrypt-1.11'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-ccrypt-1.11.drv-0/ccrypt-1.11'
make[1]: Leaving directory '/private/tmp/nix-build-ccrypt-1.11.drv-0/ccrypt-1.11'
post-installation fixup
gzipping man pages under /nix/store/2r6y25w3z3hds3gg8cj8qnzghz1iz9jl-ccrypt-1.11/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2r6y25w3z3hds3gg8cj8qnzghz1iz9jl-ccrypt-1.11/bin
patching script interpreter paths in /nix/store/2r6y25w3z3hds3gg8cj8qnzghz1iz9jl-ccrypt-1.11
```

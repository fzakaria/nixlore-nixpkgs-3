From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: fix equality testing
Date: Wed, 28 Mar 2018 08:41:00 +0000
Message-ID: <37928.c376808212@nixpkgs.nixlore.dev>
In-Reply-To: <37928@nixpkgs.nixlore.dev>
References: <37928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37928#issuecomment-376808212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37928&attempt_id=07cf7567-bdf6-4004-a43a-d65dd52627d6)

Attempted: cargo-vendor

Partial log (click to expand)
```
warning: redundant linker flag specified for library `ssl`

warning: redundant linker flag specified for library `z`

installing
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nhrwnp83kabg885h1h7x0h0967lxchr6-rust_cargo-vendor-0.1.13/lib  /nix/store/nhrwnp83kabg885h1h7x0h0967lxchr6-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/nhrwnp83kabg885h1h7x0h0967lxchr6-rust_cargo-vendor-0.1.13
/nix/store/nhrwnp83kabg885h1h7x0h0967lxchr6-rust_cargo-vendor-0.1.13
```

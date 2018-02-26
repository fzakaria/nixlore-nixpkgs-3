From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleet: 0.11.8 -> 1.0.0
Date: Mon, 26 Feb 2018 05:32:19 +0000
Message-ID: <35646.c368394606@nixpkgs.nixlore.dev>
In-Reply-To: <35646@nixpkgs.nixlore.dev>
References: <35646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35646#issuecomment-368394606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35646&attempt_id=e89b9aa8-459d-4073-b3aa-852a383b0de4)

Partial log (click to expand)
```
build-env: line 20: git: command not found
Not on Linux - skipping fleetd build
Building fleetctl...
go: disabling cache (/homeless-shelter/Library/Caches/go-build) due to initialization failure: mkdir /homeless-shelter: permission denied
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/51bv965nfyf6sqc0ckwhdl8i1jrczhib-fleet-1.0.0/bin
patching script interpreter paths in /nix/store/51bv965nfyf6sqc0ckwhdl8i1jrczhib-fleet-1.0.0
/nix/store/51bv965nfyf6sqc0ckwhdl8i1jrczhib-fleet-1.0.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: 2.0 -> 2.1
Date: Fri, 23 Nov 2018 23:15:34 +0000
Message-ID: <50968.c441328576@nixpkgs.nixlore.dev>
In-Reply-To: <50968@nixpkgs.nixlore.dev>
References: <50968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50968#issuecomment-441328576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50968&attempt_id=79d9f160-b6d1-4422-8522-9220cb480f0d)

Attempted: nnn

Partial log (click to expand)
```
install -m 0755 -d /nix/store/n15pvm7jq4chl211cz9gyaflfggmbwbn-nnn-2.1/bin
install -m 0755 nnn /nix/store/n15pvm7jq4chl211cz9gyaflfggmbwbn-nnn-2.1/bin
install -m 0755 -d /nix/store/n15pvm7jq4chl211cz9gyaflfggmbwbn-nnn-2.1/share/man/man1
install -m 0644 nnn.1 /nix/store/n15pvm7jq4chl211cz9gyaflfggmbwbn-nnn-2.1/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/n15pvm7jq4chl211cz9gyaflfggmbwbn-nnn-2.1/share/man/
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n15pvm7jq4chl211cz9gyaflfggmbwbn-nnn-2.1/bin
patching script interpreter paths in /nix/store/n15pvm7jq4chl211cz9gyaflfggmbwbn-nnn-2.1
/nix/store/n15pvm7jq4chl211cz9gyaflfggmbwbn-nnn-2.1
```

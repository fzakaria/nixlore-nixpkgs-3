From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.9.5 -> 0.10.3
Date: Wed, 11 Jul 2018 16:53:02 +0000
Message-ID: <43355.c404238824@nixpkgs.nixlore.dev>
In-Reply-To: <43355@nixpkgs.nixlore.dev>
References: <43355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43355#issuecomment-404238824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43355&attempt_id=1a3a834c-68a6-41b0-98dc-ace3906aeb07)

Attempted: vault

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2md49i7dlv5jy8sgyfnv98shy77svl1b-vault-0.10.3
shrinking /nix/store/2md49i7dlv5jy8sgyfnv98shy77svl1b-vault-0.10.3/bin/vault
cannot find section .dynamic
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2md49i7dlv5jy8sgyfnv98shy77svl1b-vault-0.10.3/bin 
patching script interpreter paths in /nix/store/2md49i7dlv5jy8sgyfnv98shy77svl1b-vault-0.10.3
checking for references to /tmp/nix-build-vault-0.10.3.drv-0 in /nix/store/2md49i7dlv5jy8sgyfnv98shy77svl1b-vault-0.10.3...
cannot find section .dynamic
/nix/store/2md49i7dlv5jy8sgyfnv98shy77svl1b-vault-0.10.3
```

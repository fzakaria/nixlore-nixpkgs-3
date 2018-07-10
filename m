From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperrogue: init at 10.4j
Date: Tue, 10 Jul 2018 21:30:13 +0000
Message-ID: <43302.c403972300@nixpkgs.nixlore.dev>
In-Reply-To: <43302@nixpkgs.nixlore.dev>
References: <43302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43302#issuecomment-403972300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43302&attempt_id=49c62d8b-73af-4571-a05c-0cee17ebf61f)

Attempted: hyperrogue

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-hyperrogue-10.4j.drv-0/source'
make[1]: Leaving directory '/tmp/nix-build-hyperrogue-10.4j.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rp35139abigmcc761l8n9gks4gqhwwxb-hyperrogue-10.4j
shrinking /nix/store/rp35139abigmcc761l8n9gks4gqhwwxb-hyperrogue-10.4j/bin/hyperrogue
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rp35139abigmcc761l8n9gks4gqhwwxb-hyperrogue-10.4j/bin 
patching script interpreter paths in /nix/store/rp35139abigmcc761l8n9gks4gqhwwxb-hyperrogue-10.4j
checking for references to /tmp/nix-build-hyperrogue-10.4j.drv-0 in /nix/store/rp35139abigmcc761l8n9gks4gqhwwxb-hyperrogue-10.4j...
/nix/store/rp35139abigmcc761l8n9gks4gqhwwxb-hyperrogue-10.4j
```

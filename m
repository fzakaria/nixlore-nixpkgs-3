From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 3.1.1 -> 4.0.3
Date: Sat, 17 Feb 2018 09:17:01 +0000
Message-ID: <34893.c366428486@nixpkgs.nixlore.dev>
In-Reply-To: <34893@nixpkgs.nixlore.dev>
References: <34893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34893#issuecomment-366428486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34893&attempt_id=1e21f711-0402-4ee2-89ac-9db6b346c33a)

Partial log (click to expand)
```
gzipping man pages under /nix/store/fri1fklyrbim8gqx27bvnpq80x6rbfi1-swift-4.0.3/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fri1fklyrbim8gqx27bvnpq80x6rbfi1-swift-4.0.3/lib  /nix/store/fri1fklyrbim8gqx27bvnpq80x6rbfi1-swift-4.0.3/libexec  /nix/store/fri1fklyrbim8gqx27bvnpq80x6rbfi1-swift-4.0.3/bin 
patching script interpreter paths in /nix/store/fri1fklyrbim8gqx27bvnpq80x6rbfi1-swift-4.0.3
checking for references to /tmp/nix-build-swift-4.0.3.drv-0 in /nix/store/fri1fklyrbim8gqx27bvnpq80x6rbfi1-swift-4.0.3...
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/fri1fklyrbim8gqx27bvnpq80x6rbfi1-swift-4.0.3
```

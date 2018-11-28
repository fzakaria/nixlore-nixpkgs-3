From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aminal: init at 0.7.4
Date: Wed, 28 Nov 2018 18:49:55 +0000
Message-ID: <51163.c442561068@nixpkgs.nixlore.dev>
In-Reply-To: <51163@nixpkgs.nixlore.dev>
References: <51163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51163#issuecomment-442561068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51163&attempt_id=8bf22f5e-36dd-42c5-bd38-d26734876d9b)

Attempted: aminal

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s40zyjz35zi4jjswh3mld6l1gq7y2g4s-aminal-0.7.4-bin
shrinking /nix/store/s40zyjz35zi4jjswh3mld6l1gq7y2g4s-aminal-0.7.4-bin/bin/aminal
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s40zyjz35zi4jjswh3mld6l1gq7y2g4s-aminal-0.7.4-bin/bin
patching script interpreter paths in /nix/store/s40zyjz35zi4jjswh3mld6l1gq7y2g4s-aminal-0.7.4-bin
checking for references to /build in /nix/store/s40zyjz35zi4jjswh3mld6l1gq7y2g4s-aminal-0.7.4-bin...
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
/nix/store/s40zyjz35zi4jjswh3mld6l1gq7y2g4s-aminal-0.7.4-bin
```

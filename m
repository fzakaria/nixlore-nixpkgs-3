From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dar: 2.5.16 -> 2.5.17
Date: Wed, 03 Oct 2018 21:42:01 +0000
Message-ID: <47817.c426813634@nixpkgs.nixlore.dev>
In-Reply-To: <47817@nixpkgs.nixlore.dev>
References: <47817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47817#issuecomment-426813634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47817&attempt_id=03a05eb6-b51d-4a7d-944c-06a19e193b0d)

Attempted: dar

Partial log (click to expand)
```
shrinking /nix/store/n4qfziryymmqbzixrdspml6njdr6pw02-dar-2.5.17/bin/dar_slave
shrinking /nix/store/n4qfziryymmqbzixrdspml6njdr6pw02-dar-2.5.17/bin/dar_split
shrinking /nix/store/n4qfziryymmqbzixrdspml6njdr6pw02-dar-2.5.17/bin/dar_xform
shrinking /nix/store/n4qfziryymmqbzixrdspml6njdr6pw02-dar-2.5.17/bin/dar
shrinking /nix/store/n4qfziryymmqbzixrdspml6njdr6pw02-dar-2.5.17/lib/libdar.so.5000.13.0
gzipping man pages under /nix/store/n4qfziryymmqbzixrdspml6njdr6pw02-dar-2.5.17/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n4qfziryymmqbzixrdspml6njdr6pw02-dar-2.5.17/lib  /nix/store/n4qfziryymmqbzixrdspml6njdr6pw02-dar-2.5.17/bin
patching script interpreter paths in /nix/store/n4qfziryymmqbzixrdspml6njdr6pw02-dar-2.5.17
checking for references to /build in /nix/store/n4qfziryymmqbzixrdspml6njdr6pw02-dar-2.5.17...
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: 3.6.1 -> 3.7.0
Date: Fri, 05 Oct 2018 23:22:30 +0000
Message-ID: <47943.c427523744@nixpkgs.nixlore.dev>
In-Reply-To: <47943@nixpkgs.nixlore.dev>
References: <47943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47943#issuecomment-427523744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47943&attempt_id=5e188fca-61db-4d68-b449-73ae64fc0af4)

Attempted: antibody

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sqp23wga9vl02qp06rfv9axjq2q4h7dp-antibody-3.7.0-bin
shrinking /nix/store/sqp23wga9vl02qp06rfv9axjq2q4h7dp-antibody-3.7.0-bin/bin/antibody
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sqp23wga9vl02qp06rfv9axjq2q4h7dp-antibody-3.7.0-bin/bin
patching script interpreter paths in /nix/store/sqp23wga9vl02qp06rfv9axjq2q4h7dp-antibody-3.7.0-bin
checking for references to /build in /nix/store/sqp23wga9vl02qp06rfv9axjq2q4h7dp-antibody-3.7.0-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/sqp23wga9vl02qp06rfv9axjq2q4h7dp-antibody-3.7.0-bin
```

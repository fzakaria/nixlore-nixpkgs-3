From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.24 -> 0.4.25
Date: Thu, 11 Oct 2018 13:24:42 +0000
Message-ID: <48210.c428953817@nixpkgs.nixlore.dev>
In-Reply-To: <48210@nixpkgs.nixlore.dev>
References: <48210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48210#issuecomment-428953817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48210&attempt_id=968e1404-8e7b-47b2-93a4-109f446457fe)

Attempted: solc

Partial log (click to expand)
```
shrinking /nix/store/mwhh612sqbwa239pgc29zpzyj2386v2q-solc-0.4.25/lib/libdevcore.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/mwhh612sqbwa239pgc29zpzyj2386v2q-solc-0.4.25
stripping (with command strip and flags -S) in /nix/store/mwhh612sqbwa239pgc29zpzyj2386v2q-solc-0.4.25/lib  /nix/store/mwhh612sqbwa239pgc29zpzyj2386v2q-solc-0.4.25/bin
patching script interpreter paths in /nix/store/mwhh612sqbwa239pgc29zpzyj2386v2q-solc-0.4.25
checking for references to /build in /nix/store/mwhh612sqbwa239pgc29zpzyj2386v2q-solc-0.4.25...
shrinking RPATHs of ELF executables and libraries in /nix/store/77r3mv7b4q3mn38v3ljb3zw3n633j59z-solc-0.4.25-dev
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/77r3mv7b4q3mn38v3ljb3zw3n633j59z-solc-0.4.25-dev
checking for references to /build in /nix/store/77r3mv7b4q3mn38v3ljb3zw3n633j59z-solc-0.4.25-dev...
```

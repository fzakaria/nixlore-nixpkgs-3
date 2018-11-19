From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.12 -> 2.5.1
Date: Mon, 19 Nov 2018 18:07:27 +0000
Message-ID: <48438.c439987948@nixpkgs.nixlore.dev>
In-Reply-To: <48438@nixpkgs.nixlore.dev>
References: <48438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48438#issuecomment-439987948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48438&attempt_id=327fe98a-e13c-4b4d-92b8-eef4c130b38c)

Attempted: geoclue2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/isq7frmx9zcvwz28dndkfh9lgm4d2i8a-geoclue-2.5.1-dev
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/isq7frmx9zcvwz28dndkfh9lgm4d2i8a-geoclue-2.5.1-dev/lib
patching script interpreter paths in /nix/store/isq7frmx9zcvwz28dndkfh9lgm4d2i8a-geoclue-2.5.1-dev
checking for references to /build/ in /nix/store/isq7frmx9zcvwz28dndkfh9lgm4d2i8a-geoclue-2.5.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/n3y8wns4m4cqh0nj40q9j58i05wz5pdz-geoclue-2.5.1-devdoc
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/n3y8wns4m4cqh0nj40q9j58i05wz5pdz-geoclue-2.5.1-devdoc
checking for references to /build/ in /nix/store/n3y8wns4m4cqh0nj40q9j58i05wz5pdz-geoclue-2.5.1-devdoc...
/nix/store/dwdlkz03gxyjw2dwlnvjxn5wlpsxjd47-geoclue-2.5.1
```

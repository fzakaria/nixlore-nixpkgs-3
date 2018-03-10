From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darling-dmg: fix build with gcc7
Date: Sat, 10 Mar 2018 18:53:15 +0000
Message-ID: <36686.c372055133@nixpkgs.nixlore.dev>
In-Reply-To: <36686@nixpkgs.nixlore.dev>
References: <36686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36686#issuecomment-372055133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36686&attempt_id=adcc25ab-96b7-41a4-9ef0-dc209755b067)

Attempted: darling-dmg

Partial log (click to expand)
```
-- Installing: /nix/store/fmc5xq5ggmqzny78qdbgsmyym6irxnbr-darling-dmg-1.0.4/bin/darling-dmg
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fmc5xq5ggmqzny78qdbgsmyym6irxnbr-darling-dmg-1.0.4
shrinking /nix/store/fmc5xq5ggmqzny78qdbgsmyym6irxnbr-darling-dmg-1.0.4/bin/darling-dmg
shrinking /nix/store/fmc5xq5ggmqzny78qdbgsmyym6irxnbr-darling-dmg-1.0.4/lib/libdmg.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fmc5xq5ggmqzny78qdbgsmyym6irxnbr-darling-dmg-1.0.4/lib  /nix/store/fmc5xq5ggmqzny78qdbgsmyym6irxnbr-darling-dmg-1.0.4/bin 
patching script interpreter paths in /nix/store/fmc5xq5ggmqzny78qdbgsmyym6irxnbr-darling-dmg-1.0.4
checking for references to /tmp/nix-build-darling-dmg-1.0.4.drv-0 in /nix/store/fmc5xq5ggmqzny78qdbgsmyym6irxnbr-darling-dmg-1.0.4...
/nix/store/fmc5xq5ggmqzny78qdbgsmyym6irxnbr-darling-dmg-1.0.4
```

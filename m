From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: 0.77 -> 0.78
Date: Wed, 08 Aug 2018 21:15:56 +0000
Message-ID: <44762.c411555041@nixpkgs.nixlore.dev>
In-Reply-To: <44762@nixpkgs.nixlore.dev>
References: <44762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44762#issuecomment-411555041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44762&attempt_id=1cc4eca6-55de-4c69-ba6d-b4aeb263fa64)

Attempted: jimtcl

Partial log (click to expand)
```
mkdir -p /nix/store/gh858dwsxqbrbc3zs3mq2fd46phz4s67-jimtcl-0.78/lib/pkgconfig
cp jimtcl.pc /nix/store/gh858dwsxqbrbc3zs3mq2fd46phz4s67-jimtcl-0.78/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gh858dwsxqbrbc3zs3mq2fd46phz4s67-jimtcl-0.78
shrinking /nix/store/gh858dwsxqbrbc3zs3mq2fd46phz4s67-jimtcl-0.78/bin/jimsh
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gh858dwsxqbrbc3zs3mq2fd46phz4s67-jimtcl-0.78/lib  /nix/store/gh858dwsxqbrbc3zs3mq2fd46phz4s67-jimtcl-0.78/bin
patching script interpreter paths in /nix/store/gh858dwsxqbrbc3zs3mq2fd46phz4s67-jimtcl-0.78
checking for references to /build in /nix/store/gh858dwsxqbrbc3zs3mq2fd46phz4s67-jimtcl-0.78...
/nix/store/gh858dwsxqbrbc3zs3mq2fd46phz4s67-jimtcl-0.78
```

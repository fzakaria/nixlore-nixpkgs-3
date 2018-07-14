From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloaty: 2018-05-22 -> 2018-06-15
Date: Sat, 14 Jul 2018 20:59:46 +0000
Message-ID: <43540.c405049483@nixpkgs.nixlore.dev>
In-Reply-To: <43540@nixpkgs.nixlore.dev>
References: <43540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43540#issuecomment-405049483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43540&attempt_id=b5990df9-024f-472c-b861-c6ec41bc48b2)

Attempted: bloaty

Partial log (click to expand)
```
Total Test time (real) =   1.29 sec
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ciyaqmyaig1g0l1fnnfy38pfj9719d6m-bloaty-2018-06-15
shrinking /nix/store/ciyaqmyaig1g0l1fnnfy38pfj9719d6m-bloaty-2018-06-15/bin/bloaty
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ciyaqmyaig1g0l1fnnfy38pfj9719d6m-bloaty-2018-06-15/lib  /nix/store/ciyaqmyaig1g0l1fnnfy38pfj9719d6m-bloaty-2018-06-15/bin
patching script interpreter paths in /nix/store/ciyaqmyaig1g0l1fnnfy38pfj9719d6m-bloaty-2018-06-15
checking for references to /build in /nix/store/ciyaqmyaig1g0l1fnnfy38pfj9719d6m-bloaty-2018-06-15...
/nix/store/ciyaqmyaig1g0l1fnnfy38pfj9719d6m-bloaty-2018-06-15
```

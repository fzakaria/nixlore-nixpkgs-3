From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansifilter: 2.4 -> 2.9
Date: Wed, 07 Mar 2018 16:13:41 +0000
Message-ID: <36427.c371191014@nixpkgs.nixlore.dev>
In-Reply-To: <36427@nixpkgs.nixlore.dev>
References: <36427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36427#issuecomment-371191014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36427&attempt_id=8e5f7112-b085-4085-9a65-e503273717f8)

Partial log (click to expand)
```
Do not hesitate to report problems. Unknown bugs are hard to fix.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fr84x4gln9fv8mqqaxg8qj07a0rs05x6-ansifilter-2.9
shrinking /nix/store/fr84x4gln9fv8mqqaxg8qj07a0rs05x6-ansifilter-2.9/bin/ansifilter
gzipping man pages under /nix/store/fr84x4gln9fv8mqqaxg8qj07a0rs05x6-ansifilter-2.9/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fr84x4gln9fv8mqqaxg8qj07a0rs05x6-ansifilter-2.9/bin
patching script interpreter paths in /nix/store/fr84x4gln9fv8mqqaxg8qj07a0rs05x6-ansifilter-2.9
checking for references to /build in /nix/store/fr84x4gln9fv8mqqaxg8qj07a0rs05x6-ansifilter-2.9...
/nix/store/fr84x4gln9fv8mqqaxg8qj07a0rs05x6-ansifilter-2.9
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipset: 6.34 -> 6.35
Date: Tue, 27 Feb 2018 03:27:23 +0000
Message-ID: <35722.c368735154@nixpkgs.nixlore.dev>
In-Reply-To: <35722@nixpkgs.nixlore.dev>
References: <35722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35722#issuecomment-368735154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35722&attempt_id=62330415-04c2-4327-aa10-3b5559590ef6)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lcqvmmivxs54x262svvfg5v99ln95yb2-ipset-6.35
shrinking /nix/store/lcqvmmivxs54x262svvfg5v99ln95yb2-ipset-6.35/sbin/ipset
shrinking /nix/store/lcqvmmivxs54x262svvfg5v99ln95yb2-ipset-6.35/lib/libipset.so.11.0.0
gzipping man pages under /nix/store/lcqvmmivxs54x262svvfg5v99ln95yb2-ipset-6.35/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lcqvmmivxs54x262svvfg5v99ln95yb2-ipset-6.35/lib  /nix/store/lcqvmmivxs54x262svvfg5v99ln95yb2-ipset-6.35/sbin
patching script interpreter paths in /nix/store/lcqvmmivxs54x262svvfg5v99ln95yb2-ipset-6.35
checking for references to /build in /nix/store/lcqvmmivxs54x262svvfg5v99ln95yb2-ipset-6.35...
moving /nix/store/lcqvmmivxs54x262svvfg5v99ln95yb2-ipset-6.35/sbin/* to /nix/store/lcqvmmivxs54x262svvfg5v99ln95yb2-ipset-6.35/bin
/nix/store/lcqvmmivxs54x262svvfg5v99ln95yb2-ipset-6.35
```

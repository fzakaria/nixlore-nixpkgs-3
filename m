From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marp: 0.0.11 -> 0.0.12
Date: Thu, 12 Apr 2018 11:58:06 +0000
Message-ID: <38839.c380779974@nixpkgs.nixlore.dev>
In-Reply-To: <38839@nixpkgs.nixlore.dev>
References: <38839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38839#issuecomment-380779974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38839&attempt_id=753a9ca8-76f6-4a5a-8e47-fb3066da0e24)

Attempted: marp

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q8kib6qhxndj4hzscdzhgvnjkaxm4mbw-marp-0.0.12
shrinking /nix/store/q8kib6qhxndj4hzscdzhgvnjkaxm4mbw-marp-0.0.12/lib/marp/libffmpeg.so
shrinking /nix/store/q8kib6qhxndj4hzscdzhgvnjkaxm4mbw-marp-0.0.12/lib/marp/libnode.so
shrinking /nix/store/q8kib6qhxndj4hzscdzhgvnjkaxm4mbw-marp-0.0.12/lib/marp/Marp
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q8kib6qhxndj4hzscdzhgvnjkaxm4mbw-marp-0.0.12/lib  /nix/store/q8kib6qhxndj4hzscdzhgvnjkaxm4mbw-marp-0.0.12/bin
patching script interpreter paths in /nix/store/q8kib6qhxndj4hzscdzhgvnjkaxm4mbw-marp-0.0.12
checking for references to /tmp/nix-build-marp-0.0.12.drv-0 in /nix/store/q8kib6qhxndj4hzscdzhgvnjkaxm4mbw-marp-0.0.12...
/nix/store/q8kib6qhxndj4hzscdzhgvnjkaxm4mbw-marp-0.0.12
```

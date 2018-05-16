From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpack: fix up broken paths
Date: Wed, 16 May 2018 13:29:55 +0000
Message-ID: <40591.c389518847@nixpkgs.nixlore.dev>
In-Reply-To: <40591@nixpkgs.nixlore.dev>
References: <40591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40591#issuecomment-389518847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40591&attempt_id=08f48a19-e6cd-497f-b51c-614fa7fcbdd8)

Attempted: mpack

Partial log (click to expand)
```
moving /nix/store/266q7kpnsa7whalf4hlrlxdk5lhs1cjx-mpack-1.6/man to /nix/store/266q7kpnsa7whalf4hlrlxdk5lhs1cjx-mpack-1.6/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/266q7kpnsa7whalf4hlrlxdk5lhs1cjx-mpack-1.6
shrinking /nix/store/266q7kpnsa7whalf4hlrlxdk5lhs1cjx-mpack-1.6/bin/munpack
shrinking /nix/store/266q7kpnsa7whalf4hlrlxdk5lhs1cjx-mpack-1.6/bin/mpack
gzipping man pages under /nix/store/266q7kpnsa7whalf4hlrlxdk5lhs1cjx-mpack-1.6/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/266q7kpnsa7whalf4hlrlxdk5lhs1cjx-mpack-1.6/bin
patching script interpreter paths in /nix/store/266q7kpnsa7whalf4hlrlxdk5lhs1cjx-mpack-1.6
checking for references to /build in /nix/store/266q7kpnsa7whalf4hlrlxdk5lhs1cjx-mpack-1.6...
/nix/store/266q7kpnsa7whalf4hlrlxdk5lhs1cjx-mpack-1.6
```

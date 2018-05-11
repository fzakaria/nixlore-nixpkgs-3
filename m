From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: 1.3.1 -> 1.3.2
Date: Fri, 11 May 2018 15:35:42 +0000
Message-ID: <40361.c388400179@nixpkgs.nixlore.dev>
In-Reply-To: <40361@nixpkgs.nixlore.dev>
References: <40361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40361#issuecomment-388400179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40361&attempt_id=a8e6a0c0-8313-4e07-961c-cdd9e5163b76)

Attempted: dunst

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/41nqz94x6682ylch4vhg5pca977ffsd0-dunst-1.3.2/lib  /nix/store/41nqz94x6682ylch4vhg5pca977ffsd0-dunst-1.3.2/bin
patching script interpreter paths in /nix/store/41nqz94x6682ylch4vhg5pca977ffsd0-dunst-1.3.2
checking for references to /build in /nix/store/41nqz94x6682ylch4vhg5pca977ffsd0-dunst-1.3.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/fvby46r3i93gsff94cs9ls9yaqid0cfq-dunst-1.3.2-man
gzipping man pages under /nix/store/fvby46r3i93gsff94cs9ls9yaqid0cfq-dunst-1.3.2-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fvby46r3i93gsff94cs9ls9yaqid0cfq-dunst-1.3.2-man
checking for references to /build in /nix/store/fvby46r3i93gsff94cs9ls9yaqid0cfq-dunst-1.3.2-man...
/nix/store/41nqz94x6682ylch4vhg5pca977ffsd0-dunst-1.3.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.44.1 -> 1.44.2
Date: Thu, 17 May 2018 15:32:55 +0000
Message-ID: <40681.c389909136@nixpkgs.nixlore.dev>
In-Reply-To: <40681@nixpkgs.nixlore.dev>
References: <40681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40681#issuecomment-389909136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40681&attempt_id=c9de9e63-fcf5-45c7-8c30-c574338d7843)

Attempted: e2fsprogs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/any0h2r2552c3bn0jqnz303rlbvh345q-e2fsprogs-1.44.2-man
gzipping man pages under /nix/store/any0h2r2552c3bn0jqnz303rlbvh345q-e2fsprogs-1.44.2-man/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/any0h2r2552c3bn0jqnz303rlbvh345q-e2fsprogs-1.44.2-man
checking for references to /build in /nix/store/any0h2r2552c3bn0jqnz303rlbvh345q-e2fsprogs-1.44.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/hphwb9nk27lj83awmzn4xg4pfkkjbmli-e2fsprogs-1.44.2-info
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hphwb9nk27lj83awmzn4xg4pfkkjbmli-e2fsprogs-1.44.2-info
checking for references to /build in /nix/store/hphwb9nk27lj83awmzn4xg4pfkkjbmli-e2fsprogs-1.44.2-info...
/nix/store/b6yabq8wh347xgs62h212lns9kyza2k1-e2fsprogs-1.44.2-bin
```

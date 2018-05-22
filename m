From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 2.6 -> 2.7
Date: Tue, 22 May 2018 18:52:56 +0000
Message-ID: <40935.c391101817@nixpkgs.nixlore.dev>
In-Reply-To: <40935@nixpkgs.nixlore.dev>
References: <40935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40935#issuecomment-391101817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40935&attempt_id=5a85e5a1-b694-4ff9-950b-ccc2322ef82d)

Attempted: tmux

Partial log (click to expand)
```
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jchg7hz9cj954861n2xs558xmrbvx32f-tmux-2.7/bin
patching script interpreter paths in /nix/store/jchg7hz9cj954861n2xs558xmrbvx32f-tmux-2.7
checking for references to /build in /nix/store/jchg7hz9cj954861n2xs558xmrbvx32f-tmux-2.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/rq5ix0n5nxzvp3s51v3d016b9vv4ckxv-tmux-2.7-man
gzipping man pages under /nix/store/rq5ix0n5nxzvp3s51v3d016b9vv4ckxv-tmux-2.7-man/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rq5ix0n5nxzvp3s51v3d016b9vv4ckxv-tmux-2.7-man
checking for references to /build in /nix/store/rq5ix0n5nxzvp3s51v3d016b9vv4ckxv-tmux-2.7-man...
/nix/store/jchg7hz9cj954861n2xs558xmrbvx32f-tmux-2.7
```

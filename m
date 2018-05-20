From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-dit: Fix darwin build
Date: Sun, 20 May 2018 10:10:37 +0000
Message-ID: <40802.c390470534@nixpkgs.nixlore.dev>
In-Reply-To: <40802@nixpkgs.nixlore.dev>
References: <40802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40802#issuecomment-390470534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40802&attempt_id=ac9d3774-a359-4fb2-b0a0-30f7d6454f55)

Attempted: gitAndTools.git-dit

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k5zvjpahqj1a738vrh5g3fmv5vf58shi-git-dit-0.4.0
shrinking /nix/store/k5zvjpahqj1a738vrh5g3fmv5vf58shi-git-dit-0.4.0/bin/git-dit
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k5zvjpahqj1a738vrh5g3fmv5vf58shi-git-dit-0.4.0/bin
patching script interpreter paths in /nix/store/k5zvjpahqj1a738vrh5g3fmv5vf58shi-git-dit-0.4.0
checking for references to /build in /nix/store/k5zvjpahqj1a738vrh5g3fmv5vf58shi-git-dit-0.4.0...
/nix/store/k5zvjpahqj1a738vrh5g3fmv5vf58shi-git-dit-0.4.0
```

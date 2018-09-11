From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: Fix darwin build
Date: Tue, 11 Sep 2018 23:14:47 +0000
Message-ID: <46551.c420457364@nixpkgs.nixlore.dev>
In-Reply-To: <46551@nixpkgs.nixlore.dev>
References: <46551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46551#issuecomment-420457364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46551&attempt_id=6a2e6d8d-64f0-4cc4-b2a4-1f2dabca6a86)

Attempted: scs

Partial log (click to expand)
```
true pri opt = 0.525044
true dua opt = 0.525044
scs pri obj= 0.525046
scs dua obj = 0.525044
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rg07dxydf8yb2kp0c1829cc3zvvp0dy4-scs-2.0.2/lib
patching script interpreter paths in /nix/store/rg07dxydf8yb2kp0c1829cc3zvvp0dy4-scs-2.0.2
/nix/store/rg07dxydf8yb2kp0c1829cc3zvvp0dy4-scs-2.0.2
```

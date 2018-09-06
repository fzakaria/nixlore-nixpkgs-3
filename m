From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.5.0 -> 6.7.0
Date: Thu, 06 Sep 2018 21:57:32 +0000
Message-ID: <46213.c419254511@nixpkgs.nixlore.dev>
In-Reply-To: <46213@nixpkgs.nixlore.dev>
References: <46213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46213#issuecomment-419254511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46213&attempt_id=19c1af57-2c9b-4713-a93d-0ca6c80b7694)

Attempted: pmd

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zkpqx55bsyvk8idwwfdlrsadn3ll8a4n-pmd-6.7.0/lib  /nix/store/zkpqx55bsyvk8idwwfdlrsadn3ll8a4n-pmd-6.7.0/bin
patching script interpreter paths in /nix/store/zkpqx55bsyvk8idwwfdlrsadn3ll8a4n-pmd-6.7.0
/nix/store/zkpqx55bsyvk8idwwfdlrsadn3ll8a4n-pmd-6.7.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/zkpqx55bsyvk8idwwfdlrsadn3ll8a4n-pmd-6.7.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masscan: 1.0.4 -> 1.0.5
Date: Mon, 03 Sep 2018 23:24:53 +0000
Message-ID: <46017.c418204746@nixpkgs.nixlore.dev>
In-Reply-To: <46017@nixpkgs.nixlore.dev>
References: <46017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46017#issuecomment-418204746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46017&attempt_id=c07767c1-c05e-4e34-a765-5ea7403849a4)

Attempted: masscan

Partial log (click to expand)
```
installing
install flags: SHELL=/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash PREFIX=\$\(out\) GITVER=1.0.5 CC=cc install
/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash: git: command not found
install -pm755 bin/masscan /nix/store/vvqblz6yidvqvza9ll0rc3lkgqavlwi4-masscan-1.0.5/bin/masscan
post-installation fixup
gzipping man pages under /nix/store/vvqblz6yidvqvza9ll0rc3lkgqavlwi4-masscan-1.0.5/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vvqblz6yidvqvza9ll0rc3lkgqavlwi4-masscan-1.0.5/bin
patching script interpreter paths in /nix/store/vvqblz6yidvqvza9ll0rc3lkgqavlwi4-masscan-1.0.5
/nix/store/vvqblz6yidvqvza9ll0rc3lkgqavlwi4-masscan-1.0.5
```

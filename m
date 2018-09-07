From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-imerge: 1.0.0 -> 1.1.0
Date: Fri, 07 Sep 2018 05:31:15 +0000
Message-ID: <46281.c419327529@nixpkgs.nixlore.dev>
In-Reply-To: <46281@nixpkgs.nixlore.dev>
References: <46281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46281#issuecomment-419327529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46281&attempt_id=ee3e5549-4a86-4a98-af9b-4e81d01fe040)

Attempted: gitAndTools.git-imerge

Partial log (click to expand)
```
installing
install flags: SHELL=/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash PREFIX= DESTDIR=\$\(out\) install
install git-imerge /nix/store/nvcmgvhh3z0ykz2i8dfvm1kiy5n0mr0y-git-imerge-1.1.0/bin
cp -f git-imerge.bashcomplete /nix/store/nvcmgvhh3z0ykz2i8dfvm1kiy5n0mr0y-git-imerge-1.1.0/etc/bash_completion.d/git-imerge
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nvcmgvhh3z0ykz2i8dfvm1kiy5n0mr0y-git-imerge-1.1.0/bin
patching script interpreter paths in /nix/store/nvcmgvhh3z0ykz2i8dfvm1kiy5n0mr0y-git-imerge-1.1.0
/nix/store/nvcmgvhh3z0ykz2i8dfvm1kiy5n0mr0y-git-imerge-1.1.0/bin/git-imerge: interpreter directive changed from " /usr/bin/env python" to "/nix/store/s9mj8zzg7b0zj7s0k4rx3hdsiayr3ckn-python-2.7.15/bin/python"
/nix/store/nvcmgvhh3z0ykz2i8dfvm1kiy5n0mr0y-git-imerge-1.1.0
```

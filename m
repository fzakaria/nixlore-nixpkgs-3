From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbfs: 2.1.1 -> 2.5.0
Date: Thu, 09 Aug 2018 08:41:31 +0000
Message-ID: <44697.c411683088@nixpkgs.nixlore.dev>
In-Reply-To: <44697@nixpkgs.nixlore.dev>
References: <44697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44697#issuecomment-411683088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44697&attempt_id=5d97e710-74fa-4231-bdd6-980ad15c4ccf)

Attempted: kbfs

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5pyajw7wnxb84962flivs106qhqrwra7-kbfs-2.5.0-bin
shrinking /nix/store/5pyajw7wnxb84962flivs106qhqrwra7-kbfs-2.5.0-bin/bin/kbfsfuse
shrinking /nix/store/5pyajw7wnxb84962flivs106qhqrwra7-kbfs-2.5.0-bin/bin/git-remote-keybase
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5pyajw7wnxb84962flivs106qhqrwra7-kbfs-2.5.0-bin/bin 
patching script interpreter paths in /nix/store/5pyajw7wnxb84962flivs106qhqrwra7-kbfs-2.5.0-bin
checking for references to /tmp/nix-build-kbfs-2.5.0.drv-0 in /nix/store/5pyajw7wnxb84962flivs106qhqrwra7-kbfs-2.5.0-bin...
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
/nix/store/5pyajw7wnxb84962flivs106qhqrwra7-kbfs-2.5.0-bin
```

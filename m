From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: 2.4.2 -> 2.5.2
Date: Mon, 17 Sep 2018 20:26:57 +0000
Message-ID: <46799.c422158688@nixpkgs.nixlore.dev>
In-Reply-To: <46799@nixpkgs.nixlore.dev>
References: <46799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46799#issuecomment-422158688
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46799&attempt_id=ba3e5828-dd52-4415-a11b-dc5a303890bc)

Attempted: git-lfs

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q5qmf88anv257x1i2wfszrr0n4bmwzjr-git-lfs-2.5.2-bin
shrinking /nix/store/q5qmf88anv257x1i2wfszrr0n4bmwzjr-git-lfs-2.5.2-bin/bin/git-lfs-test-server-api
shrinking /nix/store/q5qmf88anv257x1i2wfszrr0n4bmwzjr-git-lfs-2.5.2-bin/bin/git-lfs
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q5qmf88anv257x1i2wfszrr0n4bmwzjr-git-lfs-2.5.2-bin/bin
patching script interpreter paths in /nix/store/q5qmf88anv257x1i2wfszrr0n4bmwzjr-git-lfs-2.5.2-bin
checking for references to /build in /nix/store/q5qmf88anv257x1i2wfszrr0n4bmwzjr-git-lfs-2.5.2-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/q5qmf88anv257x1i2wfszrr0n4bmwzjr-git-lfs-2.5.2-bin
```

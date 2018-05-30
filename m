From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.6.0 -> 4.7.1
Date: Wed, 30 May 2018 23:50:28 +0000
Message-ID: <41068.c393355290@nixpkgs.nixlore.dev>
In-Reply-To: <41068@nixpkgs.nixlore.dev>
References: <41068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41068#issuecomment-393355290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41068&attempt_id=525a4226-f756-425b-9f00-8805b0a886dc)

Attempted: boogie, souper

The following builds were skipped because they don't evaluate on aarch64-linux: isabelle, haskellPackages.z3

Partial log (click to expand)
```
make[2]: Leaving directory '/build/mono-5.8.0.108/runtime'
make[1]: *** [Makefile:549: all-recursive] Error 1
make[1]: Leaving directory '/build/mono-5.8.0.108'
make: *** [Makefile:479: all] Error 2
builder for '/nix/store/zs0zps5w74vs6abkg0zdg7sqj7hfkywv-mono-5.8.0.108.drv' failed with exit code 2
cannot build derivation '/nix/store/r9gzgfiw41pj5wi5ga4mcky5makxisf4-dotnetbuildhelpers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vghxzpcpwidi2mggvi1syjqamsvjc9k1-NUnit-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9jaab31i5zknmavhcinfnqvzvg735clb-NUnit.Runners-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gybpwky1rblmwwxybx93m8k7jramwf9a-Boogie-unstable-2018-05-28.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gybpwky1rblmwwxybx93m8k7jramwf9a-Boogie-unstable-2018-05-28.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 0.1.30 -> 0.1.31
Date: Mon, 30 Jul 2018 08:17:49 +0000
Message-ID: <44222.c408784347@nixpkgs.nixlore.dev>
In-Reply-To: <44222@nixpkgs.nixlore.dev>
References: <44222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44222#issuecomment-408784347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44222&attempt_id=f3944835-d6b8-4138-b5f3-63a3cffe3a03)

Attempted: skopeo

Partial log (click to expand)
```
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z8r7g320ch5f2w3vkx2bh3ia12v6y88p-skopeo-0.1.31-bin/bin
patching script interpreter paths in /nix/store/z8r7g320ch5f2w3vkx2bh3ia12v6y88p-skopeo-0.1.31-bin
checking for references to /build in /nix/store/z8r7g320ch5f2w3vkx2bh3ia12v6y88p-skopeo-0.1.31-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/7gmrjr45sccrmpbax1gh81qa7vv9b94f-skopeo-0.1.31-man
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7gmrjr45sccrmpbax1gh81qa7vv9b94f-skopeo-0.1.31-man
checking for references to /build in /nix/store/7gmrjr45sccrmpbax1gh81qa7vv9b94f-skopeo-0.1.31-man...
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
/nix/store/z8r7g320ch5f2w3vkx2bh3ia12v6y88p-skopeo-0.1.31-bin
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 6.9.9-23 -> 6.9.9-26
Date: Fri, 08 Dec 2017 21:45:14 +0000
Message-ID: <32343.r82282150@nixpkgs.nixlore.dev>
In-Reply-To: <32343@nixpkgs.nixlore.dev>
References: <32343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32343#pullrequestreview-82282150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
these derivations will be built:
  /nix/store/ljpwlbzhm8cqf75qbcdq0i1amm1ipmvz-ImageMagick-6.9.9-25.tar.xz.drv
  /nix/store/qzhlffv0qwbnz9laf6psjqnid4v244z8-imagemagick-6.9.9-25.drv
building '/nix/store/ljpwlbzhm8cqf75qbcdq0i1amm1ipmvz-ImageMagick-6.9.9-25.tar.xz.drv' on 'ssh://mac1'...
error: build of '/nix/store/ljpwlbzhm8cqf75qbcdq0i1amm1ipmvz-ImageMagick-6.9.9-25.tar.xz.drv' on 'ssh://mac1' failed: builder for '/nix/store/ljpwlbzhm8cqf75qbcdq0i1amm1ipmvz-ImageMagick-6.9.9-25.tar.xz.drv' failed with exit code 1
cannot build derivation '/nix/store/qzhlffv0qwbnz9laf6psjqnid4v244z8-imagemagick-6.9.9-25.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qzhlffv0qwbnz9laf6psjqnid4v244z8-imagemagick-6.9.9-25.drv' failed
```

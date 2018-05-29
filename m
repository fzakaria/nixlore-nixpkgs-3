From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Boogie: update to 2018-05-28
Date: Tue, 29 May 2018 12:20:41 +0000
Message-ID: <41169.c392756110@nixpkgs.nixlore.dev>
In-Reply-To: <41169@nixpkgs.nixlore.dev>
References: <41169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41169#issuecomment-392756110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41169&attempt_id=729b4b68-ee3f-4c4c-9f8f-8f70f500053f)

Attempted: boogie

Partial log (click to expand)
```
make[2]: Leaving directory '/build/mono-5.8.0.108/runtime'
make[1]: *** [Makefile:549: all-recursive] Error 1
make[1]: Leaving directory '/build/mono-5.8.0.108'
make: *** [Makefile:479: all] Error 2
builder for '/nix/store/zxm7bilfqp4yx159cvfg154mki9lv5bf-mono-5.8.0.108.drv' failed with exit code 2
cannot build derivation '/nix/store/wspq7jhw0wbiwj6qbpzg22y4b0rgcnmz-dotnetbuildhelpers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/01fmm7hqp7xmvg3mc1wn4gf8k1sa78dj-NUnit-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lpfpfkwa31bdw0pizfxv5slpfwxdflv8-NUnit.Runners-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sj24irawn7ga3i6qmjwb5ymfn4fyhp2i-Boogie-unstable-2018-05-28.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/sj24irawn7ga3i6qmjwb5ymfn4fyhp2i-Boogie-unstable-2018-05-28.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.0.4 -> 2.1.1
Date: Mon, 21 May 2018 20:16:53 +0000
Message-ID: <40888.c390769312@nixpkgs.nixlore.dev>
In-Reply-To: <40888@nixpkgs.nixlore.dev>
References: <40888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40888#issuecomment-390769312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40888&attempt_id=eb041489-b318-4611-b038-2eb831e8885e)

Attempted: vagrant

Partial log (click to expand)
```
Result: FAIL
make[1]: *** [Makefile:47: prove] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-git-2.17.0.drv-0/git-2.17.0/t'
make: *** [Makefile:2484: test] Error 2
builder for '/nix/store/25scl53sq8xv1alp08rhmm862f5b626x-git-2.17.0.drv' failed with exit code 2
cannot build derivation '/nix/store/xd631754ax21zcndf3annsckfpshhdvy-vagrant-b95e42a.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hkbvh8clnvjz800rv0y8s0d3q5jjgnfp-ruby2.4.4-vagrant-2.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7axxxap3v8pzrnjiq025al15hdihkpn4-vagrant-2.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sbkcwrdgfxh3viy0m9p60j0ivliwx54h-vagrant-2.1.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/sbkcwrdgfxh3viy0m9p60j0ivliwx54h-vagrant-2.1.1.drv' failed
```

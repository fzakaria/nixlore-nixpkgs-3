From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: 2.075.1 -> 2.078.0
Date: Fri, 05 Jan 2018 23:13:53 +0000
Message-ID: <33483.r87048581@nixpkgs.nixlore.dev>
In-Reply-To: <33483@nixpkgs.nixlore.dev>
References: <33483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33483#pullrequestreview-87048581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
12  dmd                                 0x000000010a8edc38 _d_run_main + 504
13  dmd                                 0x000000010a6d3a60 main + 20
14  dmd                                 0x000000010a6d2934 start + 52
15  ???                                 0x0000000000000009 0x0 + 9
make: *** [Makefile:249: test_results/d_do_test] Error 255
make: Leaving directory '/private/tmp/nix-build-dmdBuild-2.078.0.drv-0/dmd/test'
builder for ‘/nix/store/zzci2kf7g6vr5d3winllzfa5ggbwyrm2-dmdBuild-2.078.0.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/5787nvwsb121jv5lnlwslxsrnsin45ga-phobosUnittests-2.078.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/8dza2y5rp2fpgkmad0jh6y1bcq26z7n9-dmd-2.078.0.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/8dza2y5rp2fpgkmad0jh6y1bcq26z7n9-dmd-2.078.0.drv’ failed
```

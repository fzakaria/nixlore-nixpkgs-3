From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AgdaStdlib: 0.14 -> 0.15
Date: Tue, 20 Mar 2018 04:15:24 +0000
Message-ID: <37405.c374468885@nixpkgs.nixlore.dev>
In-Reply-To: <37405@nixpkgs.nixlore.dev>
References: <37405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37405#issuecomment-374468885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37405&attempt_id=0df02462-cb82-4a20-86cf-65068ae7d994)

Attempted: AgdaStdlib

Partial log (click to expand)
```
cannot build derivation '/nix/store/l56jikcx47ywb3jqri4281w801qr8dxl-tasty-quickcheck-0.9.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/dybn6p04hjjfj6xxpah1ghnva9g4qr8g-base-compat-0.9.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/rbdj2a524xpclzpsmyr439c2p53x7scl-blaze-markup-0.8.2.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/awf255sy5cjgv3wcvw0hglb33d1y73qm-blaze-html-0.9.0.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/i18xy3li6ppl4zmn8pj4ycdra74pgpgw-gitrev-1.3.1.drv': 3 dependencies couldn't be built
100  303k    0  303k    0     0   412k      0 --:--:-- --:--:-- --:--:--  412k
unpacking source archive /private/tmp/nix-build-source.drv-0/v0.15.tar.gz
cannot build derivation '/nix/store/nrggjnbp3mnwl5hrdcrh93pi5lsvnvdc-Agda-2.5.3.drv': 28 dependencies couldn't be built
cannot build derivation '/nix/store/fpw79f57y53rkdfpm7pgzf73qpsjslkl-agda-stdlib-0.15.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/fpw79f57y53rkdfpm7pgzf73qpsjslkl-agda-stdlib-0.15.drv' failed
```

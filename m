From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.17.1 -> 2.18.0, round 2
Date: Thu, 28 Jun 2018 12:35:01 +0000
Message-ID: <42575.c401019209@nixpkgs.nixlore.dev>
In-Reply-To: <42575@nixpkgs.nixlore.dev>
References: <42575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42575#issuecomment-401019209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42575&attempt_id=97bd7c77-9ce7-496a-8331-44278f1412a1)

Attempted: git, gitFull

Partial log (click to expand)
```
cannot build derivation '/nix/store/zhdncxbqspnak1i3kn6sfl6bzn9w0f91-opensp-1.5.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/kck48jwbwip7b4b9xsz9g6ixj029ymb4-serf-1.3.9.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/92cll8baa995mfympkqkzizxq65xr38p-docbook2X-0.8.8.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/g8axfs3rwdlj2f1nhsdcqs2knfgk8464-libXrender-0.9.10.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/17p7x39ql012knmhf16ndkqbbby4ha7b-subversion-1.9.7.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/ilc1khy1pld25c3sv5n5ck4flrfyhn3i-git-2.18.0.drv': 29 dependencies couldn't be built
cannot build derivation '/nix/store/85z1jahrsd2r6w5fj10hv9kpv5j1h3s9-libXft-2.3.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/4bsihm57ns8rga954dz88ygcz52w1mr0-tk-8.6.6.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/8d53fx7mihp3mzc5hhg4vlni1wrdipvq-git-2.18.0.drv': 32 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8d53fx7mihp3mzc5hhg4vlni1wrdipvq-git-2.18.0.drv', '/nix/store/ilc1khy1pld25c3sv5n5ck4flrfyhn3i-git-2.18.0.drv' failed
```

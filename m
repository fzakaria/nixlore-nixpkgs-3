From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxdiff-tip: 4.0.1.20170623 -> 401
Date: Thu, 22 Mar 2018 02:32:52 +0000
Message-ID: <37605.c375159174@nixpkgs.nixlore.dev>
In-Reply-To: <37605@nixpkgs.nixlore.dev>
References: <37605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37605#issuecomment-375159174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37605&attempt_id=65083fed-c178-47ec-9d09-3faefef6c010)

Attempted: xxdiff-tip

Partial log (click to expand)
```
--     0

 11 1996k   11  236k    0
   0   307k      0  0:00:06 --:--:--  0:00:
06  307k

100 1996k  100 1996k    0     0  1967k      0  0:00:01
0:00:01 --:--:-- 1969k
unpacking source archive /tmp/nix-build-source.drv-0/5e5f885dfc43559549a81c59e9e8c9525306356a.tar.gz
output path ‘/nix/store/7qjyvciknhwyfb8w7jcci4nvmb3bhrx2-source’ has r:sha256 hash ‘0gbvxrkwkbvag3298j89smszghpr8ilxxfb0cvsknfqdf15b296w’ when ‘0x954xinn91clf0v7bg4p5nx72lzy2jf6hzhx31zi2ff2v01p4qx’ was expected
cannot build derivation ‘/nix/store/sq5xn6khxfah611bfx5vgzaiyh5f3v2f-xxdiff-401.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/sq5xn6khxfah611bfx5vgzaiyh5f3v2f-xxdiff-401.drv’ failed
```

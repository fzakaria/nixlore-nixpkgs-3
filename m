From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fplll: 5.2.0 -> 5.2.1, pythonPackages.fpylll: 0.3.0dev -> 0.4.0dev
Date: Thu, 24 May 2018 14:18:32 +0000
Message-ID: <40995.c391731978@nixpkgs.nixlore.dev>
In-Reply-To: <40995@nixpkgs.nixlore.dev>
References: <40995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40995#issuecomment-391731978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40995&attempt_id=38594ea2-3ca3-4e3a-a308-1a25d6b61973)

Attempted: python2Packages.fpylll, python3Packages.fpylll

Partial log (click to expand)
```
  ^~~~~~~
acquired default
acquired Global_A
building of '/nix/store/xpg1zk3gwmlapnsvlmvw3p3zizs7c3ky-python2.7-Cython-0.28.1.drv' timed out after 3600 seconds
building of '/nix/store/xpci0kq0rbsvj7ag9an298cy2z34skhy-python3.6-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/i9ixr29088pfvf859bg98b21p173dig5-python2.7-cysignals-1.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qp0q7gwpwbqmblldjki2y8xh2qd4f48n-python3.6-cysignals-1.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j0n234qqlznmv956aa5xb7glw5i0f58v-python2.7-fpylll-0.4.1dev.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q4jb79lslmffa1438jk3h9g1lv0g16y0-python3.6-fpylll-0.4.1dev.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/j0n234qqlznmv956aa5xb7glw5i0f58v-python2.7-fpylll-0.4.1dev.drv', '/nix/store/q4jb79lslmffa1438jk3h9g1lv0g16y0-python3.6-fpylll-0.4.1dev.drv' failed
```

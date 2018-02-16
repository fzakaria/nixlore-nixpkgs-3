From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfuse : init at unstable-2018-02-20
Date: Fri, 16 Feb 2018 19:09:03 +0000
Message-ID: <35042.c366330179@nixpkgs.nixlore.dev>
In-Reply-To: <35042@nixpkgs.nixlore.dev>
References: <35042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35042#issuecomment-366330179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35042&attempt_id=e9be5094-f3c9-4945-ac89-aea985e02408)

Partial log (click to expand)
```
trying https://github.com/vasi/squashfuse/archive/371e4bee9caa254d842913df9bdbcc795c5b342c.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   157    0   157    0     0   1266      0 --:--:-- --:--:-- --:--:--  1276
100  1733    0  1733    0     0   9959      0 --:--:-- --:--:-- --:--:--  9959
output path '/nix/store/zn50c3xlqpyfhr6fbcnvxls0l3rdv0pc-0c44cb2abe402d6e352dd47ac8b7e7495c7c2a6f.patch' has sha256 hash '08p0gsm4xxsfwkf3rjd164mxdxz4kbf7lx4syh0plai5hzflzic6' when '0z53p7pi3ap05n0bxhmka4sz12cw2cjjvc7xn9jppbyynfzx32m0' was expected
100 57614    0 57614    0     0   231k      0 --:--:-- --:--:-- --:--:--  231k
unpacking source archive /build/371e4bee9caa254d842913df9bdbcc795c5b342c.tar.gz
cannot build derivation '/nix/store/p09w0yzpzb469dajrabvigfvqihj9crk-squashfuse-0.1.101-371e4be.drv': 1 dependencies couldn't be built
error: build of '/nix/store/p09w0yzpzb469dajrabvigfvqihj9crk-squashfuse-0.1.101-371e4be.drv' failed
```

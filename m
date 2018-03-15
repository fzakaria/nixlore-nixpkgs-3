From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: 20180214 -> 20180311
Date: Thu, 15 Mar 2018 07:31:32 +0000
Message-ID: <37075.c373286129@nixpkgs.nixlore.dev>
In-Reply-To: <37075@nixpkgs.nixlore.dev>
References: <37075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37075#issuecomment-373286129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37075&attempt_id=64f996f1-baf2-4403-be25-a09cf893955e)

Attempted: papirus-icon-theme

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/caabmb55wpwiypl1ldb82piffnqmvji2-pango-1.40.14-dev' from 'https://cache.nixos.org'...
100   151    0   151    0     0    283      0 --:--:-- --:--:-- --:--:--   282
copying path '/nix/store/zgw3lgsciw8mr587r4r0fm11qjaakgzh-gtk+3-3.22.26-dev' from 'https://cache.nixos.org'...
100 14.5M    0 14.5M    0     0  1525k      0 --:--:--  0:00:09 --:--:-- 2219k
unpacking source archive /private/tmp/nix-build-source.drv-0/20180311.tar.gz
output path '/nix/store/n1a7s73v8vdin8zgnddsxbx6zm2yjsl9-source' has r:sha256 hash '05gg3ydc92k7fgbzdzzmx2wbp0wmv1yzjd2ca17kv6lv7s43vqq5' when '11a6z07awq6cxv5wrwh87sj3czdc4r0w9r8883dgg8cmxpzsg3cd' was expected
cannot build derivation '/nix/store/z9qy2r5vwhyyi7g5s4mfnx9y8kalcc5m-papirus-icon-theme-20180311.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z9qy2r5vwhyyi7g5s4mfnx9y8kalcc5m-papirus-icon-theme-20180311.drv' failed
```

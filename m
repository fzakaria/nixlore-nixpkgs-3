From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lxqt-qtplugin: 0.12.0 -> 0.13.0
Date: Wed, 04 Jul 2018 05:11:23 +0000
Message-ID: <42984.c402364898@nixpkgs.nixlore.dev>
In-Reply-To: <42984@nixpkgs.nixlore.dev>
References: <42984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42984#issuecomment-402364898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42984&attempt_id=5295d2da-660f-4cfc-bdd8-4b2c58101dba)

Attempted: lxqt.lxqt-qtplugin

Partial log (click to expand)
```

trying https://github.com/lxde/lxqt-qtplugin/archive/0.13.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   125    0   125    0     0    224      0 --:--:-- --:--:-- --:--:--   224
100   126    0   126    0     0    168      0 --:--:-- --:--:-- --:--:--   168
100 26280  100 26280    0     0  20091      0  0:00:01  0:00:01 --:--:-- 11.2M
unpacking source archive /private/tmp/nix-build-source.drv-0/0.13.0.tar.gz
cannot build derivation '/nix/store/8a5j683azbadaw5bn96n2257pnxysyaf-lxqt-qtplugin-0.13.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8a5j683azbadaw5bn96n2257pnxysyaf-lxqt-qtplugin-0.13.0.drv' failed
```

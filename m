From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lximage-qt: 0.6.0 -> 0.7.0
Date: Wed, 04 Jul 2018 05:36:45 +0000
Message-ID: <42989.c402368482@nixpkgs.nixlore.dev>
In-Reply-To: <42989@nixpkgs.nixlore.dev>
References: <42989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42989#issuecomment-402368482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42989&attempt_id=2c4561e4-ba7b-42b5-ac6e-00eb751ddb96)

Attempted: lxqt.lximage-qt

Partial log (click to expand)
```

trying https://github.com/lxde/lximage-qt/archive/0.7.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   121    0   121    0     0    238      0 --:--:-- --:--:-- --:--:--   238
100   122    0   122    0     0    181      0 --:--:-- --:--:-- --:--:--   181
100 48866  100 48866    0     0  37531      0  0:00:01  0:00:01 --:--:-- 89992
unpacking source archive /private/tmp/nix-build-source.drv-0/0.7.0.tar.gz
cannot build derivation '/nix/store/zl8q5pi265hw9iap96xlp0sh52sps0mx-lximage-qt-0.7.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/zl8q5pi265hw9iap96xlp0sh52sps0mx-lximage-qt-0.7.0.drv' failed
```

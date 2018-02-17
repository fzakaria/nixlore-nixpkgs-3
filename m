From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmon: init at 16g
Date: Sat, 17 Feb 2018 10:50:41 +0000
Message-ID: <33285.c366433122@nixpkgs.nixlore.dev>
In-Reply-To: <33285@nixpkgs.nixlore.dev>
References: <33285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33285#issuecomment-366433122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33285&attempt_id=ea8c7dca-f766-43c8-bf3e-5b108f534273)

Partial log (click to expand)
```
trying http://sourceforge.net/projects/nmon/files/lmon16g.c
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   178  100   178    0     0   1092      0 --:--:-- --:--:-- --:--:--  1085
100   307  100   307    0     0    600      0 --:--:-- --:--:-- --:--:--   600
100 15777  100 15777    0     0  22799      0 --:--:-- --:--:-- --:--:-- 22799
100   303  100   303    0     0    295      0  0:00:01  0:00:01 --:--:--     0
100  261k  100  261k    0     0   155k      0  0:00:01  0:00:01 --:--:--  155k
building '/nix/store/m7bxzxq5mpx7vwiyjn183q9dbjc55km0-nmon-16g.drv'...
/nix/store/iss9f186phnx8hxcskzh2aafxhg2q1qr-nmon-16g
```

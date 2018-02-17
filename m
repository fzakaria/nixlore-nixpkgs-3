From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmon: init at 16g
Date: Sat, 17 Feb 2018 10:50:25 +0000
Message-ID: <33285.c366433109@nixpkgs.nixlore.dev>
In-Reply-To: <33285@nixpkgs.nixlore.dev>
References: <33285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33285#issuecomment-366433109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33285&attempt_id=66c902cb-1fd9-4ef0-bbe0-a268be2813b8)

Partial log (click to expand)
```
trying http://sourceforge.net/projects/nmon/files/lmon16g.c
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   178  100   178    0     0    438      0 --:--:-- --:--:-- --:--:--   437
100   307  100   307    0     0    271      0  0:00:01  0:00:01 --:--:--   271
100   381  100   381    0     0    285      0  0:00:01  0:00:01 --:--:--     0
100   295  100   295    0     0    142      0  0:00:02  0:00:02 --:--:--   142
100  261k  100  261k    0     0   111k      0  0:00:02  0:00:02 --:--:-- 2466k
building '/nix/store/i8c4pb6y3c24fx5wk818kv5ka311fnwi-nmon-16g.drv'...
/nix/store/ix130a6rnc1f74air28ralg6z672kdf1-nmon-16g
```

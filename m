From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Thu, 01 Mar 2018 18:01:43 +0000
Message-ID: <36142.c369677219@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369677219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36142&attempt_id=e86cd5a5-4761-4e9b-991e-eeffd6b42979)

Partial log (click to expand)
```

trying https://github.com/linuxdeepin/deepin-icon-theme/archive/15.12.52.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   139    0   139    0     0    255      0 --:--:-- --:--:-- --:--:--   255
100 10.4M  100 10.4M    0     0  1708k      0  0:00:06  0:00:06 --:--:-- 2370k
unpacking source archive /private/tmp/nix-build-source.drv-0/15.12.52.tar.gz
output path '/nix/store/1jjl1m3vkbcc8l450vwj73frlkln9xmq-source' has r:sha256 hash '0a3dh9q5z1nfs7gx6zxb0vgiy8057135xcjjlc0kpgpjnwgyhp1y' when '141in9jlflmckd8rg4605dfks84p1p6b1zdbhbiwrg11xbl66f3l' was expected
cannot build derivation '/nix/store/3ss8gwing11i7k2vd3avr02m2n9ybaa1-deepin-icon-theme-15.12.52.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3ss8gwing11i7k2vd3avr02m2n9ybaa1-deepin-icon-theme-15.12.52.drv' failed
```

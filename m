From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Wed, 28 Feb 2018 21:18:39 +0000
Message-ID: <36142.c369386305@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369386305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36142&attempt_id=6bfa60ef-a1b4-4093-a11d-9c90ac702564)

Partial log (click to expand)
```

trying https://github.com/linuxdeepin/deepin-icon-theme/archive/15.12.52.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   139    0   139    0     0    206      0 --:--:-- --:--:-- --:--:--   206
100 10.4M    0 10.4M    0     0  3035k      0 --:--:--  0:00:03 --:--:-- 4378k
unpacking source archive /private/tmp/nix-build-source.drv-0/15.12.52.tar.gz
output path '/nix/store/8pxlvx23h069pwzjlbnzpjdcylml16rd-source' has r:sha256 hash '141in9jlflmckd8rg4605dfks84p1p6b1zdbhbiwrg11xbl66f3l' when '0fgmii3qzdl9n9vh7zq54n75d200w6xw7gbgzdaxjxm3b10bjl38' was expected
cannot build derivation '/nix/store/w96yajmdipnjz0xl5hm9pmy8inic027d-deepin-icon-theme-15.12.52.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w96yajmdipnjz0xl5hm9pmy8inic027d-deepin-icon-theme-15.12.52.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bombono gcc7
Date: Fri, 26 Jan 2018 23:14:18 +0000
Message-ID: <34293.r91996167@nixpkgs.nixlore.dev>
In-Reply-To: <34293@nixpkgs.nixlore.dev>
References: <34293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34293#pullrequestreview-91996167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
copying path '/nix/store/nfjqg8isf1j69chpblpmb4f8gm337byq-ffmpeg-3.4.1-bin' from 'https://cache.nixos.org'...
100  8628  100  8628    0     0   8628      0  0:00:01 --:--:--  0:00:01 15630
copying path '/nix/store/8rb113zjwnwh24pr6i2w41jnnh916yfw-hook' from 'https://cache.nixos.org'...
100  1220  100  1220    0     0   1220      0  0:00:01 --:--:--  0:00:01  1983
100 13332  100 13332    0     0  13332      0  0:00:01 --:--:--  0:00:01 18040
100   383  100   383    0     0    383      0  0:00:01 --:--:--  0:00:01   692
100  1027  100  1027    0     0   1027      0  0:00:01 --:--:--  0:00:01  1776
copying path '/nix/store/644qfmb6klvsm49drnyygv5ck1vlivmg-ffmpeg-3.4.1-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/n1fkrxfn5nd5rc5zfclqbs6dzmaymm20-bombono-1.2.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/n1fkrxfn5nd5rc5zfclqbs6dzmaymm20-bombono-1.2.4.drv' failed
```

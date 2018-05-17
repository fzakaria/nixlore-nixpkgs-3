From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 1.5.0 -> 1.8.0
Date: Thu, 17 May 2018 21:20:07 +0000
Message-ID: <40689.c390015514@nixpkgs.nixlore.dev>
In-Reply-To: <40689@nixpkgs.nixlore.dev>
References: <40689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40689#issuecomment-390015514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40689&attempt_id=f12bfd0c-f36f-4f9a-bfce-62de46c2b227)

Attempted: python36Packages.tensorflow

The following builds were skipped because they don't evaluate on x86_64-darwin: python36Packages.tensorflowWithCuda, python27Packages.tensorflow, python27Packages.tensorflowWithCuda

Partial log (click to expand)
```
copying path '/nix/store/8jcsbs0m9hklh01mmh2ydnhw1mrgsy6i-python3.6-numpy-1.14.2' from 'https://cache.nixos.org'...
copying path '/nix/store/w665fdfvvprhpag3vfg59g25hazdf4gb-python3.6-pytz-2018.3' from 'https://cache.nixos.org'...
copying path '/nix/store/4lly6wh5li3s6q2rkk8zx2w1nm8q1pkm-python3.6-six-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2150jqzv1zzgw1vzd4i2sfwkk53k98aw-python3.6-absl-py-0.1.13' from 'https://cache.nixos.org'...
copying path '/nix/store/qagjinn7pv78a1zpnwr8n01aamm67p2g-python3.6-python-dateutil-2.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7sqbq59fwl4ypbmmjg6wzb5xdj3w651c-python3.6-python-gflags-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/7ac4qpvzpgb7g8p8mfbgslvh0r4990xi-python3.6-google-apputils-0.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/f8p64j7zkp9rggsxgxn5gg6psihvm5v1-python3.6-protobuf-3.5.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ng3xslz56j2j16m8c27hi22rxi4wjnkd-python3.6-tensorflow-1.5.0' from 'https://cache.nixos.org'...
/nix/store/ng3xslz56j2j16m8c27hi22rxi4wjnkd-python3.6-tensorflow-1.5.0
```

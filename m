From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.5.18 -> 2018.7.1
Date: Sat, 21 Jul 2018 12:45:40 +0000
Message-ID: <43823.c406794472@nixpkgs.nixlore.dev>
In-Reply-To: <43823@nixpkgs.nixlore.dev>
References: <43823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43823#issuecomment-406794472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43823&attempt_id=9bdab679-6c34-491d-be02-f852f8317b6a)

Attempted: pipenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/s7s9zb94x2xdch5x3ljxkv1f6dxzm4ba-python3.6-pytest-xdist-1.22.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/8n8aiwsa9b1za53hl5xfcq4711vwg9a1-python3.6-hypothesis-3.66.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/psh9fdfps28w2br49xvfnm2syhgj7362-python3.6-chardet-3.0.4.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/sbrmay97kpal02sp211ifb91yrc59fwn-python3.6-cryptography-2.2.2.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/kcac342sngffm4csxpi62ldizya75903-python3.6-parver-0.1.1.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/3q2kl5x6i4nj96vjll1xcwcl0pysvndq-python3.6-pyOpenSSL-18.0.0.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/xcqc7k7czivssn3bnrqj3y3h9qsab23b-python3.6-urllib3-1.23.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/qfm5mjbwsl0zgyi4icrdxyy1sxs4lzrs-python3.6-requests-2.19.1.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/2fra56yfcnzvf9rj3d7drrpm8wl4h3nw-pipenv-2018.7.1.drv': 12 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2fra56yfcnzvf9rj3d7drrpm8wl4h3nw-pipenv-2018.7.1.drv' failed
```

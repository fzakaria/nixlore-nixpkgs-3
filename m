From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: sort components when writing them out
Date: Tue, 27 Feb 2018 09:52:02 +0000
Message-ID: <35835.c368812969@nixpkgs.nixlore.dev>
In-Reply-To: <35835@nixpkgs.nixlore.dev>
References: <35835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35835#issuecomment-368812969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35835&attempt_id=2c7913bd-6aea-4167-a0cd-627d63f2b5eb)

Partial log (click to expand)
```
running=/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmpyi7fp4ha
running=/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmp91i_g7o1
running=/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmpibdqsmy3
running=/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmppltaq63h
running=/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmpprkz1pyj
running=/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmpfq96akyh
Ran 114 tests in 10.209s
PASSED (id=0)
cannot build derivation '/nix/store/a87w0pdk553sj3xq3lfs893adcn1gm9i-homeassistant-0.63.3.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/a87w0pdk553sj3xq3lfs893adcn1gm9i-homeassistant-0.63.3.drv' failed
```

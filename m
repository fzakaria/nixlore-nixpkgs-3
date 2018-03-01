From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Thu, 01 Mar 2018 04:22:19 +0000
Message-ID: <36108.c369469931@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-369469931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36108&attempt_id=be016946-6bd4-4f6c-aeef-8a7891445324)

Partial log (click to expand)
```
running=/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmpd8sgywcc
running=/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmp5v625eze
running=/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmp3f0m3ufb
running=/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmpj5owp_p1
running=/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmpypg12idc
running=/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmpg685z_hy
Ran 114 tests in 7.960s
PASSED (id=0)
cannot build derivation '/nix/store/a87w0pdk553sj3xq3lfs893adcn1gm9i-homeassistant-0.63.3.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/a87w0pdk553sj3xq3lfs893adcn1gm9i-homeassistant-0.63.3.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: 0.1.8 -> 0.1.9
Date: Sun, 04 Mar 2018 13:21:18 +0000
Message-ID: <36286.c370228982@nixpkgs.nixlore.dev>
In-Reply-To: <36286@nixpkgs.nixlore.dev>
References: <36286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36286#issuecomment-370228982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36286&attempt_id=ab0ac29b-d24b-43dd-a6a6-7c8348945651)

Partial log (click to expand)
```
tests.plugins.test_simply.test_from_config('ssrf', '/tmp/nix-build-gixy-0.1.9.drv-0/source/tests/plugins/simply/ssrf/not_host_var_fp.conf', {u'severity': u'HIGH'}) ... ok
tests.plugins.test_simply.test_from_config('valid_referers', '/tmp/nix-build-gixy-0.1.9.drv-0/source/tests/plugins/simply/valid_referers/none_first.conf', {u'severity': u'HIGH'}) ... ok
tests.plugins.test_simply.test_from_config('valid_referers', '/tmp/nix-build-gixy-0.1.9.drv-0/source/tests/plugins/simply/valid_referers/none_middle.conf', {u'severity': u'HIGH'}) ... ok
tests.plugins.test_simply.test_from_config('valid_referers', '/tmp/nix-build-gixy-0.1.9.drv-0/source/tests/plugins/simply/valid_referers/wo_none_fp.conf', {u'severity': u'HIGH'}) ... ok
tests.plugins.test_simply.test_from_config('valid_referers', '/tmp/nix-build-gixy-0.1.9.drv-0/source/tests/plugins/simply/valid_referers/none_last.conf', {u'severity': u'HIGH'}) ... ok

----------------------------------------------------------------------
Ran 292 tests in 0.962s

OK
```

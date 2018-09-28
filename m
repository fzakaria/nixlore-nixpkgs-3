From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: 0.1.9 -> 0.1.20
Date: Fri, 28 Sep 2018 21:18:49 +0000
Message-ID: <47497.c425569078@nixpkgs.nixlore.dev>
In-Reply-To: <47497@nixpkgs.nixlore.dev>
References: <47497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47497#issuecomment-425569078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47497&attempt_id=6c6d2ab3-99b2-484f-8a84-e0dc34bd7b83)

Attempted: gixy

Partial log (click to expand)
```
tests.plugins.test_simply.test_from_config('ssrf', '/build/source/tests/plugins/simply/ssrf/not_host_var_fp.conf', {u'severity': u'HIGH'}) ... ok
tests.plugins.test_simply.test_from_config('valid_referers', '/build/source/tests/plugins/simply/valid_referers/none_first.conf', {u'severity': u'HIGH'}) ... ok
tests.plugins.test_simply.test_from_config('valid_referers', '/build/source/tests/plugins/simply/valid_referers/none_middle.conf', {u'severity': u'HIGH'}) ... ok
tests.plugins.test_simply.test_from_config('valid_referers', '/build/source/tests/plugins/simply/valid_referers/wo_none_fp.conf', {u'severity': u'HIGH'}) ... ok
tests.plugins.test_simply.test_from_config('valid_referers', '/build/source/tests/plugins/simply/valid_referers/none_last.conf', {u'severity': u'HIGH'}) ... ok

----------------------------------------------------------------------
Ran 296 tests in 1.056s

OK
```

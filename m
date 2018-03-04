From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: 0.1.8 -> 0.1.9
Date: Sun, 04 Mar 2018 13:21:30 +0000
Message-ID: <36286.c370228997@nixpkgs.nixlore.dev>
In-Reply-To: <36286@nixpkgs.nixlore.dev>
References: <36286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36286#issuecomment-370228997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36286&attempt_id=2a99b68c-0ce9-4a28-a608-821ab6a74d9f)

Partial log (click to expand)
```
tests.plugins.test_simply.test_from_config('add_header_multiline', '/build/source/tests/plugins/simply/add_header_multiline/more_set_headers_fp.conf', {u'severity': u'LOW'}) ... ok
tests.plugins.test_simply.test_from_config('add_header_multiline', '/build/source/tests/plugins/simply/add_header_multiline/more_set_headers.conf', {u'severity': u'LOW'}) ... ok
tests.plugins.test_simply.test_from_config('add_header_multiline', '/build/source/tests/plugins/simply/add_header_multiline/add_header_fp.conf', {u'severity': u'LOW'}) ... ok
tests.plugins.test_simply.test_from_config('add_header_multiline', '/build/source/tests/plugins/simply/add_header_multiline/add_header.conf', {u'severity': u'LOW'}) ... ok

----------------------------------------------------------------------
Ran 292 tests in 5.403s

OK
/nix/store/g2imjxccrk1an3w4278b6m4zq1bmv1xc-gixy-0.1.9
```

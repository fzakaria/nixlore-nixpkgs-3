From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: 0.1.9 -> 0.1.20
Date: Fri, 28 Sep 2018 21:20:23 +0000
Message-ID: <47497.c425569445@nixpkgs.nixlore.dev>
In-Reply-To: <47497@nixpkgs.nixlore.dev>
References: <47497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47497#issuecomment-425569445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47497&attempt_id=18807b87-125f-450f-80a0-b1c238285ca3)

Attempted: gixy

Partial log (click to expand)
```
tests.plugins.test_simply.test_from_config('add_header_multiline', '/build/source/tests/plugins/simply/add_header_multiline/more_set_headers_fp.conf', {u'severity': u'LOW'}) ... ok
tests.plugins.test_simply.test_from_config('add_header_multiline', '/build/source/tests/plugins/simply/add_header_multiline/more_set_headers.conf', {u'severity': u'LOW'}) ... ok
tests.plugins.test_simply.test_from_config('add_header_multiline', '/build/source/tests/plugins/simply/add_header_multiline/add_header_fp.conf', {u'severity': u'LOW'}) ... ok
tests.plugins.test_simply.test_from_config('add_header_multiline', '/build/source/tests/plugins/simply/add_header_multiline/add_header.conf', {u'severity': u'LOW'}) ... ok

----------------------------------------------------------------------
Ran 296 tests in 1.992s

OK
/nix/store/v4nb0g2r11ng3hl12b8jyjh83k83y76x-gixy-0.1.20
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gixy: init at 0.1.8
Date: Wed, 15 Nov 2017 14:40:27 +0000
Message-ID: <31574.r76803262@nixpkgs.nixlore.dev>
In-Reply-To: <31574@nixpkgs.nixlore.dev>
References: <31574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31574#pullrequestreview-76803262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Success for system: x86_64-linux

```
tests.plugins.test_simply.test_from_config('alias_traversal', '/tmp/nix-build-gixy-0.1.8.drv-0/source/tests/plugins/simply/alias_traversal/simple.conf', {u'severity': [u'MEDIUM', u'HIGH']}) ... ok
tests.plugins.test_simply.test_from_config('alias_traversal', '/tmp/nix-build-gixy-0.1.8.drv-0/source/tests/plugins/simply/alias_traversal/not_slashed_alias.conf', {u'severity': [u'MEDIUM', u'HIGH']}) ... ok
tests.plugins.test_simply.test_from_config('alias_traversal', '/tmp/nix-build-gixy-0.1.8.drv-0/source/tests/plugins/simply/alias_traversal/not_slashed_alias_fp.conf', {u'severity': [u'MEDIUM', u'HIGH']}) ... ok
tests.plugins.test_simply.test_from_config('alias_traversal', '/tmp/nix-build-gixy-0.1.8.drv-0/source/tests/plugins/simply/alias_traversal/slashed_alias_fp.conf', {u'severity': [u'MEDIUM', u'HIGH']}) ... ok

----------------------------------------------------------------------
Ran 290 tests in 4.458s

OK
/nix/store/llxwkj0lyqa6i4xnj9nfjdyg8pyy0xwd-gixy-0.1.8
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>

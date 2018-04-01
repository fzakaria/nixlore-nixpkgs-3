From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-gnupg: 0.4.1 -> 0.4.2
Date: Sun, 01 Apr 2018 22:46:01 +0000
Message-ID: <38310.c377822693@nixpkgs.nixlore.dev>
In-Reply-To: <38310@nixpkgs.nixlore.dev>
References: <38310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38310#issuecomment-377822693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38310&attempt_id=5d9e3f30-ee42-48aa-b93e-72061677efff)

Attempted: python27Packages.python-gnupg, python36Packages.python-gnupg

Partial log (click to expand)
```
test_key_generation_with_empty_value (test_gnupg.GPGTestCase)
Test that key generation handles empty values ... ok
test_key_generation_with_escapes (test_gnupg.GPGTestCase)
Test that key generation handles colons in key fields ... ok
test_key_generation_with_empty_value (test_gnupg.GPGTestCase)
Test that key generation handles empty values ... ok
test_key_generation_with_escapes (test_gnupg.GPGTestCase)
building of '/nix/store/96xj9sbjs7kipmirp1ylzwdlmswpcggz-python2.7-python-gnupg-0.4.2.drv' timed out after 4000 seconds
building of '/nix/store/k7c7qyf54z24za8nv20g1m7ad9h2fljc-python3.6-python-gnupg-0.4.2.drv' timed out after 4000 seconds
[31;1merror:[0m build of '/nix/store/96xj9sbjs7kipmirp1ylzwdlmswpcggz-python2.7-python-gnupg-0.4.2.drv', '/nix/store/k7c7qyf54z24za8nv20g1m7ad9h2fljc-python3.6-python-gnupg-0.4.2.drv' failed
```

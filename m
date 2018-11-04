From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-gitlab: init at 1.6.0
Date: Sun, 04 Nov 2018 17:37:12 +0000
Message-ID: <49744.c435689609@nixpkgs.nixlore.dev>
In-Reply-To: <49744@nixpkgs.nixlore.dev>
References: <49744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49744#issuecomment-435689609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49744&attempt_id=9c8b7664-e81b-47d1-a650-f5fcbd093984)

Attempted: python2.pkgs.python-gitlab, python3.pkgs.python-gitlab

Partial log (click to expand)
```
test_invalid_data (gitlab.tests.test_config.TestConfigParser) ... ok
test_invalid_id (gitlab.tests.test_config.TestConfigParser) ... ok
test_valid_data (gitlab.tests.test_config.TestConfigParser) ... ok

----------------------------------------------------------------------
Ran 88 tests in 0.858s

OK
/nix/store/82i34vjc4g0bsnl2dl6a9w5mazd79w1f-python2.7-python-gitlab-1.6.0
/nix/store/f1my8q4128g4j2gdib6qd1kv7px85sbq-python3.6-python-gitlab-1.6.0
```

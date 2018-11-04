From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-gitlab: init at 1.6.0
Date: Sun, 04 Nov 2018 17:37:10 +0000
Message-ID: <49744.c435689603@nixpkgs.nixlore.dev>
In-Reply-To: <49744@nixpkgs.nixlore.dev>
References: <49744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49744#issuecomment-435689603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49744&attempt_id=72580444-1723-427b-8146-38aba78869b6)

Attempted: python2.pkgs.python-gitlab, python3.pkgs.python-gitlab

Partial log (click to expand)
```
test_all (gitlab.tests.test_types.TestGitlabAttribute) ... ok
test_empty_input (gitlab.tests.test_types.TestListAttribute) ... ok
test_get_for_api (gitlab.tests.test_types.TestListAttribute) ... ok
test_list_input (gitlab.tests.test_types.TestListAttribute) ... ok
test_get_for_api (gitlab.tests.test_types.TestLowercaseStringAttribute) ... ok

----------------------------------------------------------------------
Ran 88 tests in 0.421s

OK
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-gitlab: init at 1.6.0
Date: Sun, 04 Nov 2018 17:37:43 +0000
Message-ID: <49744.c435689647@nixpkgs.nixlore.dev>
In-Reply-To: <49744@nixpkgs.nixlore.dev>
References: <49744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49744#issuecomment-435689647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49744&attempt_id=ea15ca55-8d56-4b68-8b68-8f76b3293ce9)

Attempted: python2.pkgs.python-gitlab, python3.pkgs.python-gitlab

Partial log (click to expand)
```
test_invalid_data (gitlab.tests.test_config.TestConfigParser) ... ok
test_invalid_id (gitlab.tests.test_config.TestConfigParser) ... ok
test_valid_data (gitlab.tests.test_config.TestConfigParser) ... ok

----------------------------------------------------------------------
Ran 88 tests in 0.418s

OK
/nix/store/h72mf91j6pam7s47jr6gwfzqwh4xi6lp-python2.7-python-gitlab-1.6.0
/nix/store/gl51laplqv2dx9d6qgb680pf7ws85vi5-python3.6-python-gitlab-1.6.0
```

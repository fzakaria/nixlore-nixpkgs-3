From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-autoindex: init at 0.6
Date: Sun, 22 Apr 2018 22:59:35 +0000
Message-ID: <38784.c383419118@nixpkgs.nixlore.dev>
In-Reply-To: <38784@nixpkgs.nixlore.dev>
References: <38784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38784#issuecomment-383419118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38784&attempt_id=fcf44f5b-1fe1-4860-8e37-c5b344f95109)

Attempted: python2.pkgs.flask-autoindex, python3.pkgs.flask-autoindex

Partial log (click to expand)
```
test_own_static_file (tests.ApplicationTestCase) ... /nix/store/qxix1jzfslmcbd75b024sgz704r94qxl-python3-3.6.5/lib/python3.6/unittest/case.py:605: ResourceWarning: unclosed file <_io.BufferedReader name='/build/Flask-AutoIndex-0.6/tests/static/helloworld.txt'>
  testMethod()
ok

----------------------------------------------------------------------
Ran 22 tests in 0.526s

OK
/nix/store/8w9asj3wiqhpi4qq89fg2ap5nfdhwhdw-python2.7-Flask-AutoIndex-0.6
/nix/store/v5wpyf5iz1kc2w80sgfwsmz0lwwkgq7f-python3.6-Flask-AutoIndex-0.6
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-autoindex: 2018-06-28 -> 0.6.1
Date: Fri, 06 Jul 2018 20:13:31 +0000
Message-ID: <43126.c403135289@nixpkgs.nixlore.dev>
In-Reply-To: <43126@nixpkgs.nixlore.dev>
References: <43126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43126#issuecomment-403135289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43126&attempt_id=193a619b-d177-4db2-bbf8-c029c50c9bc7)

Attempted: python3.pkgs.flask-autoindex

Partial log (click to expand)
```
test_own_page (tests.ApplicationTestCase) ... ok
test_own_static_file (tests.ApplicationTestCase) ... /nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/unittest/case.py:605: ResourceWarning: unclosed file <_io.BufferedReader name='/build/Flask-AutoIndex-0.6.1/tests/static/helloworld.txt'>
  testMethod()
ok

----------------------------------------------------------------------
Ran 22 tests in 0.386s

OK
/nix/store/fl78mfjakg53j9xg772ngsiz8c5mpb0y-python3.6-Flask-AutoIndex-0.6.1
```

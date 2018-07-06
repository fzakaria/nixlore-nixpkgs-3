From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-autoindex: 2018-06-28 -> 0.6.1
Date: Fri, 06 Jul 2018 21:18:56 +0000
Message-ID: <43126.c403149500@nixpkgs.nixlore.dev>
In-Reply-To: <43126@nixpkgs.nixlore.dev>
References: <43126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43126#issuecomment-403149500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43126&attempt_id=f11344c1-58c3-41ee-adcc-42db3dc96420)

Attempted: python3.pkgs.flask-autoindex

Partial log (click to expand)
```
test_own_page (tests.ApplicationTestCase) ... ok
test_own_static_file (tests.ApplicationTestCase) ... /nix/store/89ammdpygm0cx2y4184x4kfvsncc0dsr-python3-3.6.5/lib/python3.6/unittest/case.py:605: ResourceWarning: unclosed file <_io.BufferedReader name='/private/tmp/nix-build-python3.6-Flask-AutoIndex-0.6.1.drv-0/Flask-AutoIndex-0.6.1/tests/static/helloworld.txt'>
  testMethod()
ok

----------------------------------------------------------------------
Ran 22 tests in 0.099s

OK
/nix/store/lphhzvz4k5v3inmid7mwnz8h7ppild14-python3.6-Flask-AutoIndex-0.6.1
```

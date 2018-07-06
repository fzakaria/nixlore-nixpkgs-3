From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-autoindex: 2018-06-28 -> 0.6.1
Date: Fri, 06 Jul 2018 20:14:08 +0000
Message-ID: <43126.c403135419@nixpkgs.nixlore.dev>
In-Reply-To: <43126@nixpkgs.nixlore.dev>
References: <43126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43126#issuecomment-403135419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43126&attempt_id=daccb792-41d6-410c-9277-85474ef45149)

Attempted: python3.pkgs.flask-autoindex

Partial log (click to expand)
```
test_own_page (tests.ApplicationTestCase) ... ok
test_own_static_file (tests.ApplicationTestCase) ... /nix/store/bypq8sfxwrzn5c9zpa03vif4vb8ly2kk-python3-3.6.5/lib/python3.6/unittest/case.py:605: ResourceWarning: unclosed file <_io.BufferedReader name='/build/Flask-AutoIndex-0.6.1/tests/static/helloworld.txt'>
  testMethod()
ok

----------------------------------------------------------------------
Ran 22 tests in 1.128s

OK
/nix/store/3brsmw2db2kc5pdgz8d967imbbn2c789-python3.6-Flask-AutoIndex-0.6.1
```

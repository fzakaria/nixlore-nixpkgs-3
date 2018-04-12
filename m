From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-silk: init at 0.2
Date: Thu, 12 Apr 2018 16:48:14 +0000
Message-ID: <38783.c380871946@nixpkgs.nixlore.dev>
In-Reply-To: <38783@nixpkgs.nixlore.dev>
References: <38783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38783#issuecomment-380871946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38783&attempt_id=9a173020-0450-44a5-89da-598a451c7760)

Attempted: python2.pkgs.flask-silk, python3.pkgs.flask-silk

Partial log (click to expand)
```
test_icon (test.ApplicationTestCase) ... /nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/case.py:605: ResourceWarning: unclosed file <_io.BufferedReader name='/tmp/nix-build-python3.6-Flask-Silk-0.2.drv-0/Flask-Silk-0.2/flask_silk/icons/page_white.png'>
  testMethod()
ok
test_subdomain (test.ModuleTestCase) ... ok
test_urlprefix (test.ModuleTestCase) ... ok

----------------------------------------------------------------------
Ran 3 tests in 0.029s

OK
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-autoindex: init at 0.6
Date: Mon, 23 Apr 2018 22:18:05 +0000
Message-ID: <38784.c383740889@nixpkgs.nixlore.dev>
In-Reply-To: <38784@nixpkgs.nixlore.dev>
References: <38784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38784#issuecomment-383740889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38784&attempt_id=3962bb8c-e1e2-4ff5-991b-00b07adac0b1)

Attempted: python2.pkgs.flask-autoindex, python3.pkgs.flask-autoindex

Partial log (click to expand)
```
test_own_static_file (tests.ApplicationTestCase) ... /nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/case.py:605: ResourceWarning: unclosed file <_io.BufferedReader name='/build/Flask-AutoIndex-0.6/tests/static/helloworld.txt'>
  testMethod()
ok

----------------------------------------------------------------------
Ran 22 tests in 0.102s

OK
/nix/store/3xm5kn4sb6nln0a6kf8kfmllahgpnj86-python2.7-Flask-AutoIndex-0.6
/nix/store/4ajla38ga1gz2m6qdqgxm5hbw7brs2wz-python3.6-Flask-AutoIndex-0.6
```

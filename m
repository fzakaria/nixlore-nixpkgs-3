From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.flask_ldap_login: Fix build
Date: Sun, 09 Sep 2018 19:50:40 +0000
Message-ID: <46438.c419740344@nixpkgs.nixlore.dev>
In-Reply-To: <46438@nixpkgs.nixlore.dev>
References: <46438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46438#issuecomment-419740344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46438&attempt_id=70012b21-fb0c-4f77-a5b1-5562220e3521)

Attempted: python27Packages.flask_ldap_login

Partial log (click to expand)
```
/build/source/flask_ldap_login/tests/test_login_form.py:32: FlaskWTFDeprecationWarning: "csrf_enabled" is deprecated and will be removed in 1.0. Set "meta.csrf" instead.
  form = LDAPLoginForm(flask.request.form, csrf_enabled=False)
./build/source/flask_ldap_login/tests/test_login_form.py:43: FlaskWTFDeprecationWarning: "csrf_enabled" is deprecated and will be removed in 1.0. Set "meta.csrf" instead.
  form = LDAPLoginForm(flask.request.form, csrf_enabled=False)
.....
----------------------------------------------------------------------
Ran 6 tests in 0.506s

OK
/nix/store/rhzkphs676cn5g32jyf0pjha2v5vkkxl-python2.7-flask-ldap-login-0.3.4
```

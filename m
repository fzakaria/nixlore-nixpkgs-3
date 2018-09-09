From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.flask_ldap_login: Fix build
Date: Sun, 09 Sep 2018 19:37:07 +0000
Message-ID: <46438.c419739459@nixpkgs.nixlore.dev>
In-Reply-To: <46438@nixpkgs.nixlore.dev>
References: <46438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46438#issuecomment-419739459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46438&attempt_id=8a6d098e-b058-407d-b06d-ecf4367dfdcb)

Attempted: python36Packages.flask_ldap_login, python27Packages.flask_ldap_login

Partial log (click to expand)
```
-------------------- >> begin captured logging << --------------------
flask_ldap_login: DEBUG: Connecting to ldap server ldap://127.0.0.1
--------------------- >> end captured logging << ---------------------

----------------------------------------------------------------------
Ran 6 tests in 1.213s

FAILED (errors=5)
builder for '/nix/store/i91hn4bjzj8nnjiwkdf9pvb4vma1kww0-python3.6-flask-ldap-login-0.3.4.drv' failed with exit code 1
error: build of '/nix/store/i91hn4bjzj8nnjiwkdf9pvb4vma1kww0-python3.6-flask-ldap-login-0.3.4.drv' failed
```

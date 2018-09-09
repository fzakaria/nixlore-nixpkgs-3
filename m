From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.flask_ldap_login: Fix build
Date: Sun, 09 Sep 2018 19:36:54 +0000
Message-ID: <46438.c419739441@nixpkgs.nixlore.dev>
In-Reply-To: <46438@nixpkgs.nixlore.dev>
References: <46438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46438#issuecomment-419739441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46438&attempt_id=dcef1545-4116-4c2d-af3c-5b66434f3d97)

Attempted: python36Packages.flask_ldap_login, python27Packages.flask_ldap_login

Partial log (click to expand)
```
-------------------- >> begin captured logging << --------------------
flask_ldap_login: DEBUG: Connecting to ldap server ldap://127.0.0.1
--------------------- >> end captured logging << ---------------------

----------------------------------------------------------------------
Ran 6 tests in 0.280s

FAILED (errors=5)
builder for '/nix/store/jfpzi8dfp3vzff3p9y3vij60x8bkfjji-python3.6-flask-ldap-login-0.3.4.drv' failed with exit code 1
error: build of '/nix/store/jfpzi8dfp3vzff3p9y3vij60x8bkfjji-python3.6-flask-ldap-login-0.3.4.drv' failed
```

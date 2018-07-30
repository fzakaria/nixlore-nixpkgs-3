From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.reportlab: remove test files that require network for the tests to pass
Date: Mon, 30 Jul 2018 22:12:59 +0000
Message-ID: <44244.c409029091@nixpkgs.nixlore.dev>
In-Reply-To: <44244@nixpkgs.nixlore.dev>
References: <44244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44244#issuecomment-409029091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44244&attempt_id=a14c3eba-afa2-4643-bffb-eeb065b52a50)

Attempted: python2.pkgs.reportlab, python3.pkgs.reportlab

Partial log (click to expand)
```
Ran 252 tests in 261.666s

OK (skipped=2)
........................................................................................................................................................................................................s..s................................................
----------------------------------------------------------------------
Ran 252 tests in 314.769s

OK (skipped=2)
/nix/store/ifcj0cs318h190jr7r856y5v0jy3rp0g-python2.7-reportlab-3.5.2
/nix/store/6ylnmdsv15gi7d1nnlxks8bc5d5ckhc0-python3.6-reportlab-3.5.2
```

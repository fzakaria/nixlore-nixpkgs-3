From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.reportlab: remove test files that require network for the tests to pass
Date: Mon, 30 Jul 2018 22:12:51 +0000
Message-ID: <44244.c409029062@nixpkgs.nixlore.dev>
In-Reply-To: <44244@nixpkgs.nixlore.dev>
References: <44244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44244#issuecomment-409029062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44244&attempt_id=9e7d3342-db56-4163-8b56-799be6bea736)

Attempted: python2.pkgs.reportlab, python3.pkgs.reportlab

Partial log (click to expand)
```
Ran 252 tests in 227.626s

OK (skipped=2)
...........................................................................................................
----------------------------------------------------------------------
Ran 252 tests in 271.878s

OK (skipped=2)
/nix/store/k8imq2k4591cp872dvx224k4whmbcsjm-python2.7-reportlab-3.5.2
/nix/store/3lv73p8sglcg68ksx9mv03acd9g868i8-python3.6-reportlab-3.5.2
```

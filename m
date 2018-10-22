From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sievelib: init at 1.1.1
Date: Mon, 22 Oct 2018 21:28:46 +0000
Message-ID: <48817.c431994560@nixpkgs.nixlore.dev>
In-Reply-To: <48817@nixpkgs.nixlore.dev>
References: <48817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48817#issuecomment-431994560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48817&attempt_id=92d35410-6d9c-4c23-b7a8-6a1e23ad6f54)

Attempted: python3Packages.sievelib, python2Packages.sievelib

Partial log (click to expand)
```
test_vacationext_with_multiline (sievelib.tests.test_parser.ValidSyntaxes) ... ok
test_vacationext_with_single_mail_address (sievelib.tests.test_parser.ValidSyntaxes) ... ok
test_set_command (sievelib.tests.test_parser.VariablesCommands) ... ok
/nix/store/50r722fpsrddi18x7jfwddfyhgbi1200-python3.6-sievelib-1.1.1

/nix/store/linar9mzwjyy118v3fh5360d0xbp9wsf-python2.7-sievelib-1.1.1
----------------------------------------------------------------------
Ran 76 tests in 0.089s

OK
```

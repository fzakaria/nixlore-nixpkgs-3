From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sievelib: init at 1.1.1
Date: Mon, 22 Oct 2018 21:29:41 +0000
Message-ID: <48817.c431994948@nixpkgs.nixlore.dev>
In-Reply-To: <48817@nixpkgs.nixlore.dev>
References: <48817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48817#issuecomment-431994948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48817&attempt_id=9186a4a8-6574-4178-acdf-a9ee1583084a)

Attempted: python3Packages.sievelib, python2Packages.sievelib

Partial log (click to expand)
```
test_vacationext_with_multiline (sievelib.tests.test_parser.ValidSyntaxes) ... ok
test_vacationext_with_single_mail_address (sievelib.tests.test_parser.ValidSyntaxes) ... ok
test_set_command (sievelib.tests.test_parser.VariablesCommands) ... ok

----------------------------------------------------------------------
Ran 76 tests in 0.169s

OK
/nix/store/zvi771z337sk1nv9bddmx18lvqvxaw3x-python3.6-sievelib-1.1.1
/nix/store/4xwlxdwv3gzk5dgcka6ljkmdzlfp4yhv-python2.7-sievelib-1.1.1
```

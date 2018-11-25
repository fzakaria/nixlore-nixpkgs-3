From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sievelib: init at 1.1.1
Date: Sun, 25 Nov 2018 11:10:45 +0000
Message-ID: <48817.c441432454@nixpkgs.nixlore.dev>
In-Reply-To: <48817@nixpkgs.nixlore.dev>
References: <48817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48817#issuecomment-441432454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48817&attempt_id=cf48a150-ecd6-4d60-97a5-da9eea3cf107)

Attempted: python3Packages.sievelib, python2Packages.sievelib

Partial log (click to expand)
```
test_vacationext_medium (sievelib.tests.test_parser.ValidSyntaxes) ... ok
test_vacationext_with_limit (sievelib.tests.test_parser.ValidSyntaxes) ... ok
test_vacationext_with_multiline (sievelib.tests.test_parser.ValidSyntaxes) ... ok
test_vacationext_with_single_mail_address (sievelib.tests.test_parser.ValidSyntaxes) ... ok
test_set_command (sievelib.tests.test_parser.VariablesCommands) ... ok

----------------------------------------------------------------------
Ran 76 tests in 0.078s

OK
```

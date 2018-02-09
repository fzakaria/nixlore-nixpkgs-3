From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 15:32:26 +0000
Message-ID: <34761.c364466676@nixpkgs.nixlore.dev>
In-Reply-To: <34761@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#issuecomment-364466676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34761&attempt_id=638b2a41-640c-41a6-af97-a68d13261b1d)

Partial log (click to expand)
```
test_normal (tests.test_format.TestFormatParser) ... ok
test_emptry_string (tests.test_delimiter.TestTokenParser) ... ok
test_single_line (tests.test_delimiter.TestTokenParser) ... ok

----------------------------------------------------------------------
Ran 17 tests in 0.030s

OK
/nix/store/33gjar6j00krnncbg308jlax2qwhdkg2-python2.7-pyparser-1.0
/nix/store/2fn9z6f7vgs48f6fk9chp9rp7vci060l-python3.6-pyparser-1.0
```

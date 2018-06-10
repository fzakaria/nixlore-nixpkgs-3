From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.PyICU: 1.9.7 -> 2.0.3
Date: Sun, 10 Jun 2018 10:18:55 +0000
Message-ID: <41787.c396037604@nixpkgs.nixlore.dev>
In-Reply-To: <41787@nixpkgs.nixlore.dev>
References: <41787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41787#issuecomment-396037604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41787&attempt_id=c7f9ee3f-22a1-40d4-87e0-821adc23e348)

Attempted: pythonPackages.PyICU

Partial log (click to expand)
```
testCreateInstancePolymorph (test.test_BreakIterator.TestBreakIterator) ... ok
testSmileyFace (test.test_Script.TestScript) ... ok
testSurrogatePairs (test.test_Script.TestScript) ... ok
testDefault (test.test_SimpleFormatter.TestSimpleFormatter) ... ok

----------------------------------------------------------------------
Ran 43 tests in 0.704s

OK
/nix/store/r6bcpsr1nd8az3sfvyd7xkpcdbn11ykm-python2.7-PyICU-2.0.3
```

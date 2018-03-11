From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.regex: fix darwin build
Date: Sun, 11 Mar 2018 13:21:08 +0000
Message-ID: <36742.c372115107@nixpkgs.nixlore.dev>
In-Reply-To: <36742@nixpkgs.nixlore.dev>
References: <36742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36742#issuecomment-372115107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36742&attempt_id=75dc334d-fd19-4a90-9fcd-66567fa5cfb7)

Attempted: pythonPackages.regex

Partial log (click to expand)
```
test_various (test_regex.RegexTests) ... ok
test_weakref (test_regex.RegexTests) ... ok
test_word_boundary (test_regex.RegexTests) ... ok
test_word_class (test_regex.RegexTests) ... ok
test_zerowidth (test_regex.RegexTests) ... ok

----------------------------------------------------------------------
Ran 95 tests in 0.235s

OK
```

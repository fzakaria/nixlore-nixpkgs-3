From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.regex: fix darwin build
Date: Sun, 11 Mar 2018 13:25:08 +0000
Message-ID: <36742.c372115386@nixpkgs.nixlore.dev>
In-Reply-To: <36742@nixpkgs.nixlore.dev>
References: <36742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36742#issuecomment-372115386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36742&attempt_id=1c3e9f13-ab06-4b8f-be37-d8a6edf96411)

Attempted: pythonPackages.regex

Partial log (click to expand)
```
test_weakref (test_regex.RegexTests) ... ok
test_word_boundary (test_regex.RegexTests) ... ok
test_word_class (test_regex.RegexTests) ... ok
test_zerowidth (test_regex.RegexTests) ... ok

----------------------------------------------------------------------
Ran 95 tests in 1.575s

OK
/nix/store/phqrvkh73sjbgb7gh8yw2xc8hyzdhb7q-python2.7-regex-2018.02.08
```

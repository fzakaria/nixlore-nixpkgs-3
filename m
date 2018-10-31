From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180805 -> 20180910
Date: Wed, 31 Oct 2018 19:22:37 +0000
Message-ID: <48529.c434815707@nixpkgs.nixlore.dev>
In-Reply-To: <48529@nixpkgs.nixlore.dev>
References: <48529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48529#issuecomment-434815707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48529&attempt_id=fbad10ce-b6ea-4a4a-9c14-b9814e6cf216)

Attempted: emscripten

The following builds were skipped because they don't evaluate on x86_64-darwin: faust2

Partial log (click to expand)
```
----------------------------------------------------------------------
Ran 1 test in 63.048s

OK
Test suites:
['test_core']
Running test_core: (1 tests)
(checking sanity from test runner)
--------------- /running test -----------------
/nix/store/qkiz9xrhlwywnjk6v4gjvn24fsrr3vz4-emscripten-1.37.36
```

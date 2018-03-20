From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Tue, 20 Mar 2018 12:34:13 +0000
Message-ID: <36978.c374581279@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-374581279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36978&attempt_id=0e57416d-95ed-49d1-a807-6b59e0b05b4d)

Attempted: setools

Partial log (click to expand)
```
RoleTransition default role ... ok
test_060_conditional (tests.policyrep.rbacrule.RoleTransitionTest)
RoleTransition conditional expression ... ok
test_100_statement (tests.policyrep.rbacrule.RoleTransitionTest)
RoleTransition statement. ... ok

----------------------------------------------------------------------
Ran 1358 tests in 4.913s

OK (skipped=17, expected failures=1)
```

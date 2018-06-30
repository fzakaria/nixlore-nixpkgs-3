From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distrobuilder: 2018_04_28 -> 2018_06_29
Date: Sat, 30 Jun 2018 12:00:26 +0000
Message-ID: <42810.c401536689@nixpkgs.nixlore.dev>
In-Reply-To: <42810@nixpkgs.nixlore.dev>
References: <42810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42810#issuecomment-401536689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42810&attempt_id=64be42b0-1194-4c3c-97e9-6ac5fc44dcaa)

Attempted: distrobuilder

Partial log (click to expand)
```
2018/06/30 11:56:48 Running test #2: variable not in context
2018/06/30 11:56:48 Running test #3: invalid template
2018/06/30 11:56:48 Running test #4: invalid context
--- PASS: TestRenderTemplate (0.00s)
=== RUN   TestSetEnvVariables
--- PASS: TestSetEnvVariables (0.00s)
FAIL
FAIL    github.com/lxc/distrobuilder/shared     2.399s
builder for '/nix/store/6svknq4q8pw9b05idnldvv3inc01rff4-distrobuilder-2018_06_29.drv' failed with exit code 1
error: build of '/nix/store/6svknq4q8pw9b05idnldvv3inc01rff4-distrobuilder-2018_06_29.drv' failed
```

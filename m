From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distrobuilder: 2018_04_28 -> 2018_06_29
Date: Sat, 30 Jun 2018 11:59:41 +0000
Message-ID: <42810.c401536653@nixpkgs.nixlore.dev>
In-Reply-To: <42810@nixpkgs.nixlore.dev>
References: <42810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42810#issuecomment-401536653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42810&attempt_id=68fb13c3-9406-4a04-a323-911f967652c0)

Attempted: distrobuilder

Partial log (click to expand)
```
2018/06/30 11:59:40 Running test #2: variable not in context
2018/06/30 11:59:40 Running test #3: invalid template
2018/06/30 11:59:40 Running test #4: invalid context
--- PASS: TestRenderTemplate (0.00s)
=== RUN   TestSetEnvVariables
--- PASS: TestSetEnvVariables (0.00s)
FAIL
FAIL    github.com/lxc/distrobuilder/shared     2.062s
builder for '/nix/store/3p5nw6b9zq7vm9lbkd0m0qkvqw7gpl5l-distrobuilder-2018_06_29.drv' failed with exit code 1
error: build of '/nix/store/3p5nw6b9zq7vm9lbkd0m0qkvqw7gpl5l-distrobuilder-2018_06_29.drv' failed
```

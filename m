From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adr-tools: init at 2.1.0
Date: Tue, 17 Apr 2018 07:21:25 +0000
Message-ID: <39014.c381875429@nixpkgs.nixlore.dev>
In-Reply-To: <39014@nixpkgs.nixlore.dev>
References: <39014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39014#issuecomment-381875429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39014&attempt_id=dccc3ce1-836b-4852-b1d2-e663d8f6a186)

Attempted: adr-tools

Partial log (click to expand)
```
ls .
/build/source/tests/alternative-adr-directory.sh: line 4: ls: not found
ls alternative-dir
/build/source/tests/alternative-adr-directory.sh: line 5: ls: not found

adr list
/build/source/tests/alternative-adr-directory.sh: line 7: adr: not found
make: *** [Makefile:15: build/tests/alternative-adr-directory.output] Error 1
builder for '/nix/store/zlh7ghfb407f7kxid9lm2nar8avc6n64-adr-tools-2.1.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/zlh7ghfb407f7kxid9lm2nar8avc6n64-adr-tools-2.1.0.drv' failed
```

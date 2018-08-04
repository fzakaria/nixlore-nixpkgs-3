From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simp_le: 0.8.0 -> 0.9.0
Date: Sat, 04 Aug 2018 20:52:20 +0000
Message-ID: <44469.c410476896@nixpkgs.nixlore.dev>
In-Reply-To: <44469@nixpkgs.nixlore.dev>
References: <44469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44469#issuecomment-410476896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44469&attempt_id=594cf07c-5b32-40a9-9cd5-00e5580d00c6)

Attempted: simp_le

Partial log (click to expand)
```
  File "/nix/store/cx8mc8piw9pnrscfsm0h1c0yx4ih9azr-simp_le-client-0.9.0/lib/python2.7/site-packages/simp_le.py", line 629, in get_output_or_fail
    raise Error('Failed to execute external script: {0}'.format(error))
Error: Failed to execute external script: [Errno 8] Exec format error

----------------------------------------------------------------------
Ran 35 tests in 0.292s

FAILED (errors=1)
builder for '/nix/store/fi085yjck3j8v7dw5851x1jx4mbw5lyw-simp_le-client-0.9.0.drv' failed with exit code 2
error: build of '/nix/store/fi085yjck3j8v7dw5851x1jx4mbw5lyw-simp_le-client-0.9.0.drv' failed
```

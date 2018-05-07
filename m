From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: fix tests on aarch64
Date: Mon, 07 May 2018 21:19:49 +0000
Message-ID: <40143.c387210148@nixpkgs.nixlore.dev>
In-Reply-To: <40143@nixpkgs.nixlore.dev>
References: <40143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40143#issuecomment-387210148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40143&attempt_id=b980b932-fec7-4c3e-9853-c794864c33f3)

Attempted: sit

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `sit`.

To learn more, run the command again with --verbose.
builder for '/nix/store/4vw5qd3rya27asg1sm4c4dlfaf4w1f8f-sit-0.3.2.drv' failed with exit code 101
error: build of '/nix/store/4vw5qd3rya27asg1sm4c4dlfaf4w1f8f-sit-0.3.2.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitebox-tools: init at 0.9.0
Date: Tue, 10 Jul 2018 15:40:33 +0000
Message-ID: <43218.c403869070@nixpkgs.nixlore.dev>
In-Reply-To: <43218@nixpkgs.nixlore.dev>
References: <43218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43218#issuecomment-403869070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43218&attempt_id=131742cc-d843-4023-8082-d1995c1cb3de)

Attempted: whitebox-tools

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `whitebox_tools`.

To learn more, run the command again with --verbose.
builder for '/nix/store/z75nbfh8m4v0gazbzbja0w1nk3i71rc9-whitebox_tools-0.9.0.drv' failed with exit code 101
[31;1merror:[0m build of '/nix/store/z75nbfh8m4v0gazbzbja0w1nk3i71rc9-whitebox_tools-0.9.0.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.9.0 -> 0.10.0
Date: Fri, 07 Sep 2018 23:22:49 +0000
Message-ID: <46331.c419591291@nixpkgs.nixlore.dev>
In-Reply-To: <46331@nixpkgs.nixlore.dev>
References: <46331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46331#issuecomment-419591291
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46331&attempt_id=9221ec98-bcaa-44d6-9cc5-33e113bc5411)

Attempted: ripgrep

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `ripgrep`.

To learn more, run the command again with --verbose.
builder for '/nix/store/f7kmxd0h0f2r13qyd1sdkg08c0rx6id6-ripgrep-0.10.0.drv' failed with exit code 101
error: build of '/nix/store/f7kmxd0h0f2r13qyd1sdkg08c0rx6id6-ripgrep-0.10.0.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tree: init at 0.18.0
Date: Tue, 22 May 2018 19:26:06 +0000
Message-ID: <40924.c391111604@nixpkgs.nixlore.dev>
In-Reply-To: <40924@nixpkgs.nixlore.dev>
References: <40924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40924#issuecomment-391111604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40924&attempt_id=4808c334-8095-491b-8ac9-429da53f3e06)

Attempted: cargo-tree

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `cargo-tree`.

To learn more, run the command again with --verbose.
builder for '/nix/store/cbc8g5nrsajwipv3cq6hl0ykfz7837gn-cargo-tree-0.18.0.drv' failed with exit code 101
[31;1merror:[0m build of '/nix/store/cbc8g5nrsajwipv3cq6hl0ykfz7837gn-cargo-tree-0.18.0.drv' failed
```

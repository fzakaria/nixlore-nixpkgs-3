From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperfine: 1.1.0 -> 1.3.0
Date: Mon, 01 Oct 2018 22:23:32 +0000
Message-ID: <47521.c426084217@nixpkgs.nixlore.dev>
In-Reply-To: <47521@nixpkgs.nixlore.dev>
References: <47521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47521#issuecomment-426084217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47521&attempt_id=86b638a7-bad8-49b2-9f55-36f13a95985b)

Attempted: hyperfine

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `hyperfine`.

To learn more, run the command again with --verbose.
builder for '/nix/store/qn4izjnsjsxvw3a5i5dinzrw9d0imh85-hyperfine-1.3.0.drv' failed with exit code 101
error: build of '/nix/store/qn4izjnsjsxvw3a5i5dinzrw9d0imh85-hyperfine-1.3.0.drv' failed
```

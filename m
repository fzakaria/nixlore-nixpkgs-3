From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: init at 1.8.6
Date: Sun, 18 Feb 2018 13:44:08 +0000
Message-ID: <35103.c366517135@nixpkgs.nixlore.dev>
In-Reply-To: <35103@nixpkgs.nixlore.dev>
References: <35103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35103#issuecomment-366517135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35103&attempt_id=1c0489d1-8355-412a-8622-0fff066fd2e9)

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `watchexec`.

To learn more, run the command again with --verbose.
builder for '/nix/store/ldk16hrj8lyi732w82vhawzd41bfd60c-watchexec-1.8.6.drv' failed with exit code 101
error: build of '/nix/store/ldk16hrj8lyi732w82vhawzd41bfd60c-watchexec-1.8.6.drv' failed
```

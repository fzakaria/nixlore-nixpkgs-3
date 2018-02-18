From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: init at 1.8.6
Date: Sun, 18 Feb 2018 14:10:13 +0000
Message-ID: <35103.c366518786@nixpkgs.nixlore.dev>
In-Reply-To: <35103@nixpkgs.nixlore.dev>
References: <35103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35103#issuecomment-366518786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35103&attempt_id=389434fe-86a5-47fd-a5f5-60c6b535aae2)

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `watchexec`.

To learn more, run the command again with --verbose.
builder for '/nix/store/dn780fnvs1rzscgz1ra2mpnk7pxmya2a-watchexec-1.8.6.drv' failed with exit code 101
error: build of '/nix/store/dn780fnvs1rzscgz1ra2mpnk7pxmya2a-watchexec-1.8.6.drv' failed
```

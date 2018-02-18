From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: init at 1.8.6
Date: Sun, 18 Feb 2018 13:57:12 +0000
Message-ID: <35103.c366517940@nixpkgs.nixlore.dev>
In-Reply-To: <35103@nixpkgs.nixlore.dev>
References: <35103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35103#issuecomment-366517940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35103&attempt_id=3fab7a8e-f7be-4542-8e3c-7897bb7443a1)

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `watchexec`.

To learn more, run the command again with --verbose.
builder for '/nix/store/ylfms88alkml3iigmf45gjhl1wmnz1k2-watchexec-1.8.6.drv' failed with exit code 101
error: build of '/nix/store/ylfms88alkml3iigmf45gjhl1wmnz1k2-watchexec-1.8.6.drv' failed
```

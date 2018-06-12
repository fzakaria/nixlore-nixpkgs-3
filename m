From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.3.2 -> 0.4.0
Date: Tue, 12 Jun 2018 08:28:51 +0000
Message-ID: <41863.c396509288@nixpkgs.nixlore.dev>
In-Reply-To: <41863@nixpkgs.nixlore.dev>
References: <41863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41863#issuecomment-396509288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41863&attempt_id=f4bdf3bc-f5a3-450b-b5ec-df50a1958734)

Attempted: sit

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `sit-web`.

To learn more, run the command again with --verbose.
builder for '/nix/store/hpc6lrfds7i8c6w97k0qw93jfg1mrwvj-sit-0.4.0.drv' failed with exit code 101
error: build of '/nix/store/hpc6lrfds7i8c6w97k0qw93jfg1mrwvj-sit-0.4.0.drv' failed
```

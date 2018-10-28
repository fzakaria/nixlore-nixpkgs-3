From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixdoc: init at 1.0.1
Date: Sun, 28 Oct 2018 22:05:52 +0000
Message-ID: <49358.c433745839@nixpkgs.nixlore.dev>
In-Reply-To: <49358@nixpkgs.nixlore.dev>
References: <49358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49358#issuecomment-433745839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49358&attempt_id=44903215-a11a-46aa-b417-63dca800ab8d)

Attempted: nixdoc

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `structopt-derive`.
warning: build failed, waiting for other jobs to finish...
error: build failed
builder for '/nix/store/2r0kmgyj1gbidbc9sizlx1pnb3m45g7d-nixdoc-1.0.1.drv' failed with exit code 101
error: build of '/nix/store/2r0kmgyj1gbidbc9sizlx1pnb3m45g7d-nixdoc-1.0.1.drv' failed
```

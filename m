From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Tue, 11 Sep 2018 21:21:27 +0000
Message-ID: <46362.c420429789@nixpkgs.nixlore.dev>
In-Reply-To: <46362@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#issuecomment-420429789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46362&attempt_id=e544843f-128c-4d12-b5e2-2c3944c5a2fb)

Attempted: alacritty

Partial log (click to expand)
```
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ conflicting implementation for `u8`

error: aborting due to previous error

For more information about this error, try `rustc --explain E0119`.
error: Could not compile `winit`.
warning: build failed, waiting for other jobs to finish...
error: build failed
builder for '/nix/store/69pgvahdf92rlg4qsbhifn98wnvzslhc-alacritty-unstable-2018-08-05.drv' failed with exit code 101
error: build of '/nix/store/69pgvahdf92rlg4qsbhifn98wnvzslhc-alacritty-unstable-2018-08-05.drv' failed
```

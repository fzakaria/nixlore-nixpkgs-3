From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: 2018-08-30 -> 0.2.0
Date: Mon, 01 Oct 2018 11:00:30 +0000
Message-ID: <47591.c425868062@nixpkgs.nixlore.dev>
In-Reply-To: <47591@nixpkgs.nixlore.dev>
References: <47591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47591#issuecomment-425868062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47591&attempt_id=f0eacdd8-dd14-421b-aba2-da44b645f8c7)

Attempted: alacritty

Partial log (click to expand)
```
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ conflicting implementation for `u8`

error: aborting due to previous error

For more information about this error, try `rustc --explain E0119`.
error: Could not compile `winit`.
warning: build failed, waiting for other jobs to finish...
error: build failed
builder for '/nix/store/1v56bsxjpcfml2xy9kgxnbh5yjlsad66-alacritty-unstable-0.2.0.drv' failed with exit code 101
error: build of '/nix/store/1v56bsxjpcfml2xy9kgxnbh5yjlsad66-alacritty-unstable-0.2.0.drv' failed
```

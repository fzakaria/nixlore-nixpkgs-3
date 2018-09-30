From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.9.0.2018-06-22 -> 0.9.0.2018-09-30
Date: Sun, 30 Sep 2018 21:06:55 +0000
Message-ID: <47566.c425752132@nixpkgs.nixlore.dev>
In-Reply-To: <47566@nixpkgs.nixlore.dev>
References: <47566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47566#issuecomment-425752132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47566&attempt_id=1a63fc65-2088-4fb2-bb2d-be7a29002177)

Attempted: i3status-rust

Partial log (click to expand)
```
   |                     ^^^^^^^ Could not find `statvfs` in `sys`

error: aborting due to previous error

For more information about this error, try `rustc --explain E0432`.
error: Could not compile `i3status-rs`.

To learn more, run the command again with --verbose.
builder for '/nix/store/q5sflnffyg5jpyfkgxabsdffam78qc9g-i3status-rust-0.9.0.2018-09-30.drv' failed with exit code 101
error: build of '/nix/store/q5sflnffyg5jpyfkgxabsdffam78qc9g-i3status-rust-0.9.0.2018-09-30.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.9.0.2018-03-31 -> 0.9.0.2018-06-22
Date: Sun, 24 Jun 2018 23:18:18 +0000
Message-ID: <42403.c399796750@nixpkgs.nixlore.dev>
In-Reply-To: <42403@nixpkgs.nixlore.dev>
References: <42403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42403#issuecomment-399796750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42403&attempt_id=80224d43-4b1f-438d-b7c1-c14912cd9bdd)

Attempted: i3status-rust

Partial log (click to expand)
```
   |                     ^^^^^^^ Could not find `statvfs` in `sys`

error: aborting due to previous error

For more information about this error, try `rustc --explain E0432`.
error: Could not compile `i3status-rs`.

To learn more, run the command again with --verbose.
builder for '/nix/store/6bq72ha4zjygmhrsr946i7wv2w42gp27-i3status-rust-0.9.0.2018-06-22.drv' failed with exit code 101
error: build of '/nix/store/6bq72ha4zjygmhrsr946i7wv2w42gp27-i3status-rust-0.9.0.2018-06-22.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxipng: 1.0.1 -> 2.1.0
Date: Sun, 05 Aug 2018 07:17:50 +0000
Message-ID: <44488.c410501052@nixpkgs.nixlore.dev>
In-Reply-To: <44488@nixpkgs.nixlore.dev>
References: <44488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44488#issuecomment-410501052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44488&attempt_id=6d64003f-d084-4adf-9db2-e83190cb6096)

Attempted: oxipng

Partial log (click to expand)
```
   |                                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: aborting due to 2 previous errors

For more information about this error, try `rustc --explain E0658`.
error: Could not compile `oxipng`.

To learn more, run the command again with --verbose.
builder for '/nix/store/6ss28qyy7rn9mcdwqr0prrphvm1k24sm-oxipng-2.1.0.drv' failed with exit code 101
error: build of '/nix/store/6ss28qyy7rn9mcdwqr0prrphvm1k24sm-oxipng-2.1.0.drv' failed
```

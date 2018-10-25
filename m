From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: add for debugging failing builds
Date: Thu, 25 Oct 2018 09:05:36 +0000
Message-ID: <42371.c432973219@nixpkgs.nixlore.dev>
In-Reply-To: <42371@nixpkgs.nixlore.dev>
References: <42371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42371#issuecomment-432973219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42371&attempt_id=6b0a02e0-ea13-4fa0-84c2-b4e18c2d1290)

Attempted: breakpointHook, cntr

Partial log (click to expand)
```

   Compiling parking_lot v0.5.5
error: aborting due to 3 previous errors

For more information about this error, try `rustc --explain E0308`.
error: Could not compile `cntr-nix`.

To learn more, run the command again with --verbose.
builder for '/nix/store/3z9l5bgbl07dycb0n03afcvnkgx5lgvw-cntr-1.2.0.drv' failed with exit code 101
error: build of '/nix/store/3z9l5bgbl07dycb0n03afcvnkgx5lgvw-cntr-1.2.0.drv' failed
```

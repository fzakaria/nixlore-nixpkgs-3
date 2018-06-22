From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: add for debugging failing builds
Date: Fri, 22 Jun 2018 13:46:00 +0000
Message-ID: <42371.c399447816@nixpkgs.nixlore.dev>
In-Reply-To: <42371@nixpkgs.nixlore.dev>
References: <42371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42371#issuecomment-399447816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42371&attempt_id=211d5207-7b2f-481b-9464-5f6fb12a5b78)

Attempted: breakpointHook, cntr

Partial log (click to expand)
```
              found type `*mut i8`

error: aborting due to 3 previous errors

For more information about this error, try `rustc --explain E0308`.
error: Could not compile `cntr-nix`.

To learn more, run the command again with --verbose.
builder for '/nix/store/l3w9qhri50a6lq0mhilyl12an5ccm1f7-cntr-1.2.0.drv' failed with exit code 101
error: build of '/nix/store/l3w9qhri50a6lq0mhilyl12an5ccm1f7-cntr-1.2.0.drv' failed
```

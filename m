From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.4.6 -> 0.4.8
Date: Fri, 08 Jun 2018 16:50:10 +0000
Message-ID: <41094.c395820568@nixpkgs.nixlore.dev>
In-Reply-To: <41094@nixpkgs.nixlore.dev>
References: <41094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41094#issuecomment-395820568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41094&attempt_id=eebf7025-7d2d-45f6-b6a4-15d97b209ad4)

Attempted: xidlehook

Partial log (click to expand)
```
   |     ^^^^^^^^ Could not find `signalfd` in `sys`

error: aborting due to previous error

For more information about this error, try `rustc --explain E0432`.
error: Could not compile `xidlehook`.

To learn more, run the command again with --verbose.
builder for '/nix/store/qjsx56zv43yv4r9rppcxnm2fs58px62c-xidlehook-0.4.7.drv' failed with exit code 101
error: build of '/nix/store/qjsx56zv43yv4r9rppcxnm2fs58px62c-xidlehook-0.4.7.drv' failed
```

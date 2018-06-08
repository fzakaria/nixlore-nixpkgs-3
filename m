From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.4.6 -> 0.4.8
Date: Fri, 08 Jun 2018 20:09:10 +0000
Message-ID: <41094.c395876121@nixpkgs.nixlore.dev>
In-Reply-To: <41094@nixpkgs.nixlore.dev>
References: <41094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41094#issuecomment-395876121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41094&attempt_id=ce29bb70-6608-419e-974e-1e64122fb0fd)

Attempted: xidlehook

Partial log (click to expand)
```
   |     ^^^^^^^^ Could not find `signalfd` in `sys`

error: aborting due to previous error

For more information about this error, try `rustc --explain E0432`.
error: Could not compile `xidlehook`.

To learn more, run the command again with --verbose.
builder for '/nix/store/53968v91zg8y174ja3d9rl66kq8bbhx0-xidlehook-0.4.8.drv' failed with exit code 101
error: build of '/nix/store/53968v91zg8y174ja3d9rl66kq8bbhx0-xidlehook-0.4.8.drv' failed
```

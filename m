From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gutenberg: 0.4.1 -> 0.4.2
Date: Tue, 09 Oct 2018 21:25:26 +0000
Message-ID: <48104.c428358171@nixpkgs.nixlore.dev>
In-Reply-To: <48104@nixpkgs.nixlore.dev>
References: <48104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48104#issuecomment-428358171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48104&attempt_id=ef600cd3-4317-47b7-a4d1-f5b40adde015)

Attempted: gutenberg

Partial log (click to expand)
```
warning: build failed, waiting for other jobs to finish...
error: failed to write /private/tmp/nix-build-gutenberg-0.4.2.drv-0/rustcQDOp42/rust.metadata.bin: No space left on device (os error 28)

error: aborting due to previous error

error: Could not compile `tera`.

To learn more, run the command again with --verbose.
builder for '/nix/store/jc5k2sp3xcci1plwlmlhix4n57bkqmcb-gutenberg-0.4.2.drv' failed with exit code 101
error: build of '/nix/store/jc5k2sp3xcci1plwlmlhix4n57bkqmcb-gutenberg-0.4.2.drv' failed
```

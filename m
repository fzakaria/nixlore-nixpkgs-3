From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.5.0 -> 0.5.1
Date: Wed, 08 Aug 2018 09:58:15 +0000
Message-ID: <44700.c411353156@nixpkgs.nixlore.dev>
In-Reply-To: <44700@nixpkgs.nixlore.dev>
References: <44700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44700#issuecomment-411353156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44700&attempt_id=2bab066a-3b46-4a04-bf61-2f1af7ff322a)

Attempted: skim

Partial log (click to expand)
```
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
LLVM ERROR: IO failure on output stream: No space left on device
error: Could not compile `bootstrap`.

To learn more, run the command again with --verbose.
failed to run: /nix/store/sc1kbb2p9dcd9h5ba5j7p7rrw8afr7q8-rustc-bootstrap-1.26.2/bin/cargo build --manifest-path /build/rustc-1.27.0-src/src/bootstrap/Cargo.toml --frozen
Build completed unsuccessfully in 0:02:23
make: *** [Makefile:28: all] Error 1
error: unexpected end-of-file
```

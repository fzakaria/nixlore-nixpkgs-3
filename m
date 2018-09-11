From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-edit: 0.2.0 -> 0.3.0
Date: Tue, 11 Sep 2018 13:40:25 +0000
Message-ID: <46100.c420278340@nixpkgs.nixlore.dev>
In-Reply-To: <46100@nixpkgs.nixlore.dev>
References: <46100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46100#issuecomment-420278340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46100&attempt_id=b00b5141-4f53-4a1b-b4fb-430dd0f89ecd)

Attempted: cargo-edit

Partial log (click to expand)
```
could not be found. If you have OpenSSL installed you can likely fix this by
installing `pkg-config`.

', /build/cargo-edit-0.3.0-vendor/openssl-sys/build/main.rs:232:5
note: Run with `RUST_BACKTRACE=1` for a backtrace.

warning: build failed, waiting for other jobs to finish...
error: build failed
builder for '/nix/store/7b2q48ilsxr15d2l8f353n91yk7a6qkf-cargo-edit-0.3.0.drv' failed with exit code 101
error: build of '/nix/store/7b2q48ilsxr15d2l8f353n91yk7a6qkf-cargo-edit-0.3.0.drv' failed
```

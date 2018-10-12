From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.40.0 -> 0.42.2
Date: Fri, 12 Oct 2018 13:49:21 +0000
Message-ID: <48236.c429331969@nixpkgs.nixlore.dev>
In-Reply-To: <48236@nixpkgs.nixlore.dev>
References: <48236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48236#issuecomment-429331969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48236&attempt_id=17e991cc-6602-4c19-90de-f75bde634472)

Attempted: rust-bindgen

Partial log (click to expand)
```
   Compiling textwrap v0.10.0
   Compiling proc-macro2 v0.3.5
   Compiling regex-syntax v0.6.2
   Compiling memchr v2.1.0
   Compiling lazy_static v1.1.0
error: Could not compile `proc-macro2`.
warning: build failed, waiting for other jobs to finish...
error: build failed
builder for '/nix/store/yy65gawq5jr4fs7fy8yraqd2w9ynwx6y-rust-bindgen-0.42.2.drv' failed with exit code 101
error: build of '/nix/store/yy65gawq5jr4fs7fy8yraqd2w9ynwx6y-rust-bindgen-0.42.2.drv' failed
```

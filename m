From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_6_x: 6.2.414.27 -> 6.9.427.14
Date: Fri, 07 Sep 2018 21:26:30 +0000
Message-ID: <46113.c419570174@nixpkgs.nixlore.dev>
In-Reply-To: <46113@nixpkgs.nixlore.dev>
References: <46113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46113#issuecomment-419570174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46113&attempt_id=5e3c176c-46ce-49b4-9477-9b716150857f)

Attempted: v8_6_x

Partial log (click to expand)
```
Unable to checkout 2113ea7e106f8a964e0445ba38f289d2aa845edd from https://chromium.googlesource.com/external/github.com/WebAssembly/spec.git.
builder for '/nix/store/m42249vjb3px6p8k41vz2h4anxvm96sg-spec-2113ea7.drv' failed with exit code 1
error: RPC failed; curl 56 OpenSSL SSL_read: SSL_ERROR_SYSCALL, errno 104
fatal: The remote end hung up unexpectedly
fatal: early EOF
fatal: index-pack failed
Unable to checkout a6c1d05ac4fed084fa047e4c52ab2a8c9c2a8aef from https://chromium.googlesource.com/external/github.com/tc39/test262.git.
builder for '/nix/store/xjmcd5f6lkyrvwkkh5fyl44s4kl3r2w2-test262-a6c1d05.drv' failed with exit code 1
cannot build derivation '/nix/store/fmnvr7d7rpz34alm8f2k11bsxsppchr4-v8-6.9.427.14.drv': 2 dependencies couldn't be built
error: build of '/nix/store/fmnvr7d7rpz34alm8f2k11bsxsppchr4-v8-6.9.427.14.drv' failed
```

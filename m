From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir: 1.7.0 -> 1.7.2
Date: Mon, 06 Aug 2018 20:46:22 +0000
Message-ID: <44534.c410847624@nixpkgs.nixlore.dev>
In-Reply-To: <44534@nixpkgs.nixlore.dev>
References: <44534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44534#issuecomment-410847624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44534&attempt_id=ad9e066c-0423-4dd4-bffc-3ba0f7177b97)

Attempted: elixir

Partial log (click to expand)
```
 CXX    aarch64-unknown-linux-gnu/wxe_impl.o
 CXX    aarch64-unknown-linux-gnu/wxe_helpers.o
 CXX    aarch64-unknown-linux-gnu/wxe_callback_impl.o
 CXX    aarch64-unknown-linux-gnu/wxe_return.o
 CXX    aarch64-unknown-linux-gnu/wxe_gl.o
 CXX    aarch64-unknown-linux-gnu/wxe_funcs.o
building of '/nix/store/k93s0zpgkzvdviwa9g0457sg148jjl9y-erlang-19.3.6.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/cdfvqp3hlbh5g4pzh5wzrr2vc1cs9gp0-rebar-2.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dby33r0yd6p63fxlp0w3s2kr25y7shcj-elixir-1.6.5.drv': 2 dependencies couldn't be built
error: build of '/nix/store/dby33r0yd6p63fxlp0w3s2kr25y7shcj-elixir-1.6.5.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: 3.7.13.3 -> 3.7.13.4
Date: Fri, 28 Sep 2018 22:15:17 +0000
Message-ID: <47491.c425581008@nixpkgs.nixlore.dev>
In-Reply-To: <47491@nixpkgs.nixlore.dev>
References: <47491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47491#issuecomment-425581008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47491&attempt_id=c4dc33b6-0f23-4bbc-a20a-a6c8c69faba6)

Attempted: gnuradio

Partial log (click to expand)
```
[ 50%] Generating burst_shaper_cc.h, burst_shaper_ff.h
[ 50%] Built target digital_generated_includes
[ 50%] Generating burst_shaper_cc_impl.cc, burst_shaper_ff_impl.cc
[ 50%] Generating chunks_to_symbols_bf_impl.h, chunks_to_symbols_bc_impl.h, chunks_to_symbols_sf_impl.h, chunks_to_symbols_sc_impl.h, chunks_to_symbols_if_impl.h, chunks_to_symbols_ic_impl.h
[ 50%] Generating chunks_to_symbols_bf_impl.cc, chunks_to_symbols_bc_impl.cc, chunks_to_symbols_sf_impl.cc, chunks_to_symbols_sc_impl.cc, chunks_to_symbols_if_impl.cc, chunks_to_symbols_ic_impl.cc
[ 50%] Generating burst_shaper_cc_impl.h, burst_shaper_ff_impl.h
Scanning dependencies of target gnuradio-digital
[ 50%] Building CXX object gr-digital/lib/CMakeFiles/gnuradio-digital.dir/chunks_to_symbols_bf_impl.cc.o
building of '/nix/store/1kf6wqlx5x459l0kvp6lp78288r1c09g-gnuradio-3.7.13.4.drv' timed out after 1800 seconds
error: build of '/nix/store/1kf6wqlx5x459l0kvp6lp78288r1c09g-gnuradio-3.7.13.4.drv' failed
```

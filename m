From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] palemoon: 27.9.4 -> 28.2.1
Date: Wed, 28 Nov 2018 20:04:23 +0000
Message-ID: <51161.c442585785@nixpkgs.nixlore.dev>
In-Reply-To: <51161@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161#issuecomment-442585785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51161&attempt_id=86c7724d-e287-42dc-a4ea-a831f8248b7e)

Attempted: palemoon

Partial log (click to expand)
```
25:34.92 In file included from /build/palemoon-src/obj-x86_64-pc-linux-gnu/js/src/Unified_cpp_js_src40.cpp:11:0:
25:34.92 /build/palemoon-src/js/src/wasm/WasmTextToBinary.cpp:1898:11: note: 'result' was declared here
25:34.92      Float result;
25:34.92            ^
25:53.92 libjs_static.a
25:58.46 libxul_s.a.desc
25:58.46 libxul.so
26:08.94 js
building of '/nix/store/cmppnmxwk9x29kj76ww5dgzqkdp6qvlv-palemoon-28.2.1.drv' timed out after 1800 seconds
error: build of '/nix/store/cmppnmxwk9x29kj76ww5dgzqkdp6qvlv-palemoon-28.2.1.drv' failed
```

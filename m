From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Wed, 17 Oct 2018 22:19:23 +0000
Message-ID: <48602.c430809562@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-430809562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=224bc138-f39b-4946-9d70-473be1fc763e)

Attempted: boost, c-ares, curl, nghttp2, sqlite, zlib

Partial log (click to expand)
```
/nix/store/5gspi9ciwadjciyzwnv3sf62xldv2jwc-boost-1.67_0
/nix/store/6l5vcif0hrrfpf45l0ihpv7whxh0l6q2-c-ares-1.14.0
/nix/store/zsh4gk0wh5kqqrv6ccxppfx3yfr91ckm-curl-7.61.1-bin
/nix/store/zljl0n5h7bngvmhngb2khkd3pnry6fzb-nghttp2-1.32.0-bin
/nix/store/69cb698rvaf6w5d62hrw2l4mwc5yddhs-sqlite-3.24.0-bin
/nix/store/di0d17idlw6fxf3qwpfyxciw94ywi664-zlib-1.2.11
```

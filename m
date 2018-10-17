From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Wed, 17 Oct 2018 22:19:30 +0000
Message-ID: <48602.c430809592@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-430809592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=4d15dbae-9d28-4f8a-b521-6792e037b18d)

Attempted: boost, c-ares, curl, nghttp2, sqlite, zlib

Partial log (click to expand)
```
/nix/store/5p4sjmpqcv8r0hv70gqbjnqq80qdf7sz-boost-1.67_0
/nix/store/k68jlv0igd9whsyh29wk272lh04bq5bv-c-ares-1.14.0
/nix/store/2ykbr3xysk7y43bsb1g5nlpawh0ir7kz-curl-7.61.1-bin
/nix/store/agw8k9x60xxlh9xw3as9p509bdw2vx01-nghttp2-1.32.0-bin
/nix/store/ids1d30hxlf61hy1zchcw732a4i5zp35-sqlite-3.24.0-bin
/nix/store/x0aj2fsd3hskn1fckk3w4b8bl6mx8m1s-zlib-1.2.11
```

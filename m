From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Wed, 17 Oct 2018 20:12:10 +0000
Message-ID: <48602.c430771370@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-430771370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=21cc5993-99bf-48ac-b570-5b68077ae6a7)

Attempted: boost, c-ares, curl, nghttp2, sqlite, zlib

Partial log (click to expand)
```
/nix/store/8agdspzw9921n0qm757gwv05ls06zgmd-boost-1.67_0/lib/libboost_wave.dylib: fixing dylib
/nix/store/8agdspzw9921n0qm757gwv05ls06zgmd-boost-1.67_0/lib/libboost_wserialization.dylib: fixing dylib
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/1n1shbx1j4izi7cl81383z46s1i7bkkj-boost-1.67_0-dev
/nix/store/8agdspzw9921n0qm757gwv05ls06zgmd-boost-1.67_0
/nix/store/zbczpl20b0cvm0yij1gdyc1arxb6drk7-c-ares-1.14.0
/nix/store/yiaz7mkm56jgas1ynffcac15p0iz349b-curl-7.61.1-bin
/nix/store/xp3w82g418n3p47hclb2rcd8h5dqj78v-nghttp2-1.32.0-bin
/nix/store/97zmdhlal5h46p6cd4zchhc3ya9zq6za-sqlite-3.24.0-bin
/nix/store/c4c69v0x6r5vcn6kq6nk46wa8n24ww62-zlib-1.2.11
```

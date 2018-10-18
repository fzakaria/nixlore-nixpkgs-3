From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Thu, 18 Oct 2018 19:58:04 +0000
Message-ID: <48602.c431141672@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-431141672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=6ff90085-98cf-4cdf-8b0b-5e047db121b4)

Attempted: boost, c-ares, curl, nghttp2, sqlite, zlib

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/s42jn6v0rslfixk6jpdldc5f8xl3mlr1-boost-1.67_0-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s42jn6v0rslfixk6jpdldc5f8xl3mlr1-boost-1.67_0-dev
checking for references to /build in /nix/store/s42jn6v0rslfixk6jpdldc5f8xl3mlr1-boost-1.67_0-dev...
/nix/store/z9iy0r4w0dhgq19yrxxbky76p1cfgr1r-boost-1.67_0
/nix/store/rshs7r6pm9d78mxfvx7b44pahq9zkcls-c-ares-1.14.0
/nix/store/kl0b52170q11qv9iqzf83ak36qr6l2ph-curl-7.61.1-bin
/nix/store/x3v4wvgpzr019ghcdygnh7dhp3zsq38l-nghttp2-1.32.0-bin
/nix/store/sjfb0am2sjihhbls373q05gy72c03h8v-sqlite-3.24.0-bin
/nix/store/di0d17idlw6fxf3qwpfyxciw94ywi664-zlib-1.2.11
```

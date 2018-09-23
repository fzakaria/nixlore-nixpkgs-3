From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set mysql socket path if mysql[i] or pdo_mysql support is enabled
Date: Sun, 23 Sep 2018 16:02:58 +0000
Message-ID: <47227.c423826918@nixpkgs.nixlore.dev>
In-Reply-To: <47227@nixpkgs.nixlore.dev>
References: <47227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47227#issuecomment-423826918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47227&attempt_id=9a3ab0bd-2840-4c37-a730-dccff41852db)

Attempted: php

Partial log (click to expand)
```
copying path '/nix/store/galwrkwxx6xqdd5n6alh3fsm3pvswn5z-clang-wrapper-5.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/70apd71n6ng1ws4mbx6ciiqjc30vcwdq-stdenv-darwin' from 'https://cache.nixos.org'...
building '/nix/store/dxh67a8l063mvhmn9cfjqpmj48rq3n6z-php-7.2.8.drv'...
/nix/store/8zbc9ycngkmz95a0qqcmqf58qq5c680q-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/8zbc9ycngkmz95a0qqcmqf58qq5c680q-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/8zbc9ycngkmz95a0qqcmqf58qq5c680q-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/8zbc9ycngkmz95a0qqcmqf58qq5c680q-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/8zbc9ycngkmz95a0qqcmqf58qq5c680q-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: Resource temporarily unavailable
builder for '/nix/store/dxh67a8l063mvhmn9cfjqpmj48rq3n6z-php-7.2.8.drv' failed with exit code 254
error: build of '/nix/store/dxh67a8l063mvhmn9cfjqpmj48rq3n6z-php-7.2.8.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: limit concurrent jobs to the maximum supported number
Date: Mon, 24 Sep 2018 15:46:22 +0000
Message-ID: <47255.c424023224@nixpkgs.nixlore.dev>
In-Reply-To: <47255@nixpkgs.nixlore.dev>
References: <47255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47255#issuecomment-424023224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47255&attempt_id=f2efa452-6dfa-4948-b77a-c23fec974313)

Attempted: boost155, boost164, boost167

Partial log (click to expand)
```
/nix/store/pg5rpi0n4wbgwfy57av3apr48r4lz9fx-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/pg5rpi0n4wbgwfy57av3apr48r4lz9fx-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/pg5rpi0n4wbgwfy57av3apr48r4lz9fx-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/pg5rpi0n4wbgwfy57av3apr48r4lz9fx-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/pg5rpi0n4wbgwfy57av3apr48r4lz9fx-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/pg5rpi0n4wbgwfy57av3apr48r4lz9fx-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/pg5rpi0n4wbgwfy57av3apr48r4lz9fx-stdenv-darwin/setup: fork: Resource temporarily unavailable
builder for '/nix/store/7d63adbz38zm8qp49lb4m8b7n7z84fwh-boost-1.55.0.drv' failed with exit code 254
builder for '/nix/store/gg7yplard6lfwm73zwvw024y244glkls-boost-1.64.0.drv' failed with exit code 254
error: build of '/nix/store/7d63adbz38zm8qp49lb4m8b7n7z84fwh-boost-1.55.0.drv', '/nix/store/gg7yplard6lfwm73zwvw024y244glkls-boost-1.64.0.drv' failed
```

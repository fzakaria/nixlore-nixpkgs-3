From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a Cross Compiler for a Bare Bones Freestanding Program (Bootloader/OS)
Date: Sat, 12 Aug 2017 14:07:23 +0000
Message-ID: <28160.c321983472@nixpkgs.nixlore.dev>
In-Reply-To: <28160@nixpkgs.nixlore.dev>
References: <28160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28160#issuecomment-321983472
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `--target configure flag set for binutils`

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/binutils/default.nix#L94 means we do pass it when it differs from `--host`. That comment is saying I'd like to always pass it, but that means always having prefixed binaries---a good idea but a big breaking change I rather save for `18.03`.

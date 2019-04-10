From: "ekmecic" <ekmecic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang 8 fails to build on MacOS Mojave
Date: Wed, 10 Apr 2019 06:41:03 +0000
Message-ID: <59241.c481554928@nixpkgs.nixlore.dev>
In-Reply-To: <59241@nixpkgs.nixlore.dev>
References: <59241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59241#issuecomment-481554928
X-GitHub-Login: ekmecic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into the same issue. Here's my diagnostic output: 
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.5.0, macOS 10.14.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels: `"nixpkgs-19.09pre173720.d73f16d6767"`
 - nixpkgs: `/Users/e/.nix-defexpr/channels/nixpkgs`

I tried working around it by not building the broken target. [Here's a post](https://discourse.nixos.org/t/avoid-building-clang-tools-extra-targets/2632/3) I made on discourse about it.

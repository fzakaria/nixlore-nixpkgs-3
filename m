From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: add all addons
Date: Wed, 21 Sep 2022 00:36:14 +0000
Message-ID: <14671.c1253053864@nixpkgs.nixlore.dev>
In-Reply-To: <14671@nixpkgs.nixlore.dev>
References: <14671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-1253053864
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I do not think it meets `nixpkgs` requirements for reproducibility[^1], it was enough for my use case to build a custom version of Caddy with the plugins I needed using `xcaddy`. In case it's helpful, see https://github.com/NixOS/nixpkgs/pull/191883#issuecomment-1250652290.

[^1]: Even opinions about the fixed derivation used by `buildGoModule` vary, see https://github.com/NixOS/nix/issues/2270.

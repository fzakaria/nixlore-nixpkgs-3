From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud update: General error: 1 no such table: oc_appconfig
Date: Fri, 23 Aug 2019 10:29:58 +0000
Message-ID: <67323.c524263877@nixpkgs.nixlore.dev>
In-Reply-To: <67323@nixpkgs.nixlore.dev>
References: <67323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67323#issuecomment-524263877
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's a local checkout with some changes (but none to nextcloud).
`system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.3pre20190712_aa82f8b, channels(teto): "", channels(root): "", nixpkgs: /home/teto/nixpkgs`

I've just tried running the nixops deploy `NIX_PATH=nixpkgs=channel:nixos-unstable ./dev-shell` (which would now be 54c76638733ca5e85aefea3caefd3286e8b537c5) with the same result.

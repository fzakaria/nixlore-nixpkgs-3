From: "alltom" <alltom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Darwin stdenv to work on Sierra
Date: Wed, 12 Oct 2016 08:13:17 +0000
Message-ID: <19470.c253147904@nixpkgs.nixlore.dev>
In-Reply-To: <19470@nixpkgs.nixlore.dev>
References: <19470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19470#issuecomment-253147904
X-GitHub-Login: alltom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would test this, but I'm having some trouble getting started. [The "Hacking" section of the manual](http://nixos.org/nix/manual/#chap-hacking) seems to require that you already have nix installed, and [the nixpkgs README](https://github.com/NixOS/nixpkgs) only mentions NixOS instructions. Is it possible to bootstrap on macOS?

(I'd originally installed nix using [the `try-reflex` script in reflex-platform](https://github.com/reflex-frp/reflex-platform), which installs a binary distribution of nix, but I deleted that installation when all the binaries stopped working after the upgrade.)

From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackage.cohttp: 2.0.0 -> 2.1.3
Date: Fri, 23 Aug 2019 13:36:00 +0000
Message-ID: <67218.c524317793@nixpkgs.nixlore.dev>
In-Reply-To: <67218@nixpkgs.nixlore.dev>
References: <67218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67218#issuecomment-524317793
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, I didn't see the first sentence of the PR. 

It is interesting that the "rebuild report" for https://github.com/NixOS/nixpkgs/pull/67008 doesn't list ocamlPackage.cohttp. nixpkgs-update is using pretty much the exact same thing that OfBorg uses for determining the number of packages that changed. It also looks like nix-review must not be detecting the dependency.

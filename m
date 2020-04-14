From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages: jackline: switch to mirage-crypto and update dependencies
Date: Tue, 14 Apr 2020 08:50:38 +0000
Message-ID: <85142.c613311740@nixpkgs.nixlore.dev>
In-Reply-To: <85142@nixpkgs.nixlore.dev>
References: <85142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85142#issuecomment-613311740
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's a bit unfortunate! I've rebased all the duplicate addition out of my branch, it should be mergeable again. `nixpkgs-review` reports no errors.

I added the `-unix` and `-combinators` subvariants of `mirage-flow` and `mirage-clock`, you didn't add, not sure if you want to keep them. Also I noticed you didn't set `minimumOCamlVersion` for the packages, have we dropped this approach for `ocamlPackages`?

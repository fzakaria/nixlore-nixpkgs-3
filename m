From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beluga: 20180403 -> unstable-2020-03-11
Date: Tue, 07 Apr 2020 03:21:23 +0000
Message-ID: <84535.c610151191@nixpkgs.nixlore.dev>
In-Reply-To: <84535@nixpkgs.nixlore.dev>
References: <84535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84535#issuecomment-610151191
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I thought `ocamlPackages.iri` (hence `ocamlPackages.xtmpl` and hence `stog`) were previously broken but that doesn't seem to be the case.

I guess the best solution here is to add a `sedlex/1.x` expression? [edit: there's already a 2.nix]

From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-modules: fix naming: "_" -> "-"
Date: Wed, 08 Jul 2015 22:16:19 +0000
Message-ID: <8705.c119747340@nixpkgs.nixlore.dev>
In-Reply-To: <8705@nixpkgs.nixlore.dev>
References: <8705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8705#issuecomment-119747340
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation to unify the naming of ocam modules is coming from my attempt to merge a larger set of new ocaml modules, PR #5529. It might be that I misunderstood Eelco's comment in #5529, but thought that dashes would be preferred to underscores.

I'm not pushing for dashes or underscores, I just think we should agree on one scheme. :) E.g, having the 'ocaml_' hierarchy prefix separated by '_' would make a lot of sense as well. Do you know what the rule is for Haskell, Python and all the other packages?

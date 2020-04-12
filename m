From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] stdenv: support __structuredAttrs, opt-in per package
Date: Sun, 12 Apr 2020 06:35:58 +0000
Message-ID: <85042.c612571588@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042#issuecomment-612571588
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can get on board with this sort of thing, but I think it's important we have a bounded transitional period and don't go on supporting both indefinitely.

Sure. From my perspective at least, supporting both is just a migration strategy — a means to help the migration go faster. I'd love to see it progress to being able to hardwire the `__structuredAttrs` in `mkDerivation` to true within a few months, and I'd be glad to contribute to making that happen if y'all / the community are on board with it.

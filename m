From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Sun, 11 Jun 2017 17:58:53 +0000
Message-ID: <26287.c307645749@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#issuecomment-307645749
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only skimmed all this, but if we're blocked on the function type, why not use some attrmaps instead of function maps?  Nix is lazy, so there's not too much difference. (EDIT: and the memoization we get might actually be a good thing.)

I also don't have any idea about problems caused by cross-compiling NixOS, but I guess we would better leave such questions for some later iteration.

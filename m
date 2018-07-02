From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Idris packages clean ups and updates
Date: Mon, 02 Jul 2018 12:50:23 +0000
Message-ID: <42861.c401793734@nixpkgs.nixlore.dev>
In-Reply-To: <42861@nixpkgs.nixlore.dev>
References: <42861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42861#issuecomment-401793734
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is however also confusing having to specify dependencies `prelude` and `base` manually when ipkg files don't list them, an eventual idris2nix tool would be a more direct translation. Also, this corresponds to Idris `--noprelude` and `--nobasepkgs` flags.

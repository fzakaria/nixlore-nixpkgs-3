From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-modules: fix naming: "_" -> "-"
Date: Thu, 03 Sep 2015 07:18:54 +0000
Message-ID: <8705.c137358044@nixpkgs.nixlore.dev>
In-Reply-To: <8705@nixpkgs.nixlore.dev>
References: <8705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8705#issuecomment-137358044
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell currently uses Hackage names exactly as they are, e.g. `"3dmodels" = callPackage ...`, [link to docs](http://nixos.org/nixpkgs/manual/#how-to-install-haskell-packages). I now used the same way with TeX, as I couldn't find a way how to transliterate sensibly names starting with digits (except for adding some prefix, but I find that ugly as well).

Actually, I don't see a problem in using two attribute-naming systems at once &ndash; one as aliases to the other. It might help people that are used to RPM/DEB (a large fraction Linux installations).

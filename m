From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Wed, 15 Jun 2022 21:28:27 +0000
Message-ID: <56338.c1156963588@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-1156963588
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've deprecated pathogen in https://github.com/NixOS/nixpkgs/pull/154814 because it brings nothing that I know of compared to vim packaging system. I would like to remove the rest as well. Well-designed plugins should not need plugin manager customizations to shave off 2ms. More advanced frameworks can live in flakes as for instance https://github.com/vi-tality/neovitality

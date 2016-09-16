From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: guideline/hints for module style
Date: Fri, 16 Sep 2016 21:08:38 +0000
Message-ID: <18603.c247709554@nixpkgs.nixlore.dev>
In-Reply-To: <18603@nixpkgs.nixlore.dev>
References: <18603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18603#issuecomment-247709554
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> triggering import-from-derivation, is possible, but shunned. A comment in nixpkgs states it being controversial but no documentation pointers mentioning why.

It makes nix _build_ stuff during _evaluation_, which breaks assumptions of some tools and people, and it currently doesn't work on Hydra AFAIK.

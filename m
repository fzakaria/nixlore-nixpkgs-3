From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-modules: fix naming: "_" -> "-"
Date: Mon, 20 Jul 2015 08:17:15 +0000
Message-ID: <8705.c122805864@nixpkgs.nixlore.dev>
In-Reply-To: <8705@nixpkgs.nixlore.dev>
References: <8705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8705#issuecomment-122805864
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Naming guidelines [are documented](http://nixos.org/nixpkgs/manual/#sec-package-naming) and say we want to be close to upstream naming, which is typically dashes. However, mass rename is always controversial, as it would break code of people depending on those modules. EDIT: Especially, in this case I don't see any significant difference/advantage to do the change.

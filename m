From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lab: generate and install zsh completion
Date: Mon, 18 Mar 2019 22:16:04 +0000
Message-ID: <57842.c474122544@nixpkgs.nixlore.dev>
In-Reply-To: <57842@nixpkgs.nixlore.dev>
References: <57842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57842#issuecomment-474122544
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The initial version of buildGoModule had both the $bin and the $out outputs. However, @Mic92 pointed out that all of the buildGoPackage derivations had a useful output ($bin) and a rather empty and useless output $out and he was unable to consolidate both due to all packages (and possibly outside nixpkgs) usage of buildGoPackage. Since buildGoModule was a new infrastructure, we wanted to consolidate the outputs.

Right, all outputs should provide some sort of use. Think you made the correct decision there.

> https://kalbas.it/2019/03/17/announcing-the-new-golang-infrastructure-buildgomodule/ :)

Nice writeup :+1: Thank you for your contributions to the Golang infrastructure.

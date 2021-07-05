From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdf-tools doesn't build epdfinfo binary
Date: Mon, 05 Jul 2021 21:53:02 +0000
Message-ID: <33296.c874343679@nixpkgs.nixlore.dev>
In-Reply-To: <33296@nixpkgs.nixlore.dev>
References: <33296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33296#issuecomment-874343679
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so the NixOS way of doing things doesn't work? https://nixos.org/manual/nixos/stable/index.html#module-services-emacs-adding-packages
I think that is the way used by home-manager:
https://github.com/nix-community/home-manager/blob/97d183e2e466808f5d7cd1c838815bedd88f37fe/modules/programs/emacs.nix#L11-L14

I just changed the way I did things and the effect is really different so I'm suspecting the result to be different as well!
In the case that it succeeds, should both the NixOS manual and the home-manager module get updated?
(I'm using the native comp build so it will take a while to build)

From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: improve description of community tools
Date: Sun, 22 Dec 2019 23:37:27 +0000
Message-ID: <75074.c568312852@nixpkgs.nixlore.dev>
In-Reply-To: <75074@nixpkgs.nixlore.dev>
References: <75074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75074#issuecomment-568312852
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace, the feedback from @adisbladis and @datakurre suggests there is not a clear consensus for how to word the last sentence of my pull request. Would you prefer to just delete that sentence, or should we try to come up with a consensus?

@adisbladis and @datakurre, does the following sound OK?

>While `nixpkgs` and all the tools above are valid sources of Python package derivations, it is safest to pick just one, in order to avoid package tree conflicts. If you need to extend the Python package derivations from `nixpkgs`, you can write your own or try using [setup.nix](https://github.com/nix-community/setup.nix).

From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: pdf-tools binary server no longer installed
Date: Mon, 01 Jan 2018 20:49:53 +0000
Message-ID: <28468.c354675554@nixpkgs.nixlore.dev>
In-Reply-To: <28468@nixpkgs.nixlore.dev>
References: <28468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28468#issuecomment-354675554
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently using the nixos-unstable channel and when adding `melpaStablePackages.pdf-tools` to my `emacsWithPackages` list, I get a /nix/store/...emacs-pdf-tools-0.8/ directory _not_ containing an epdfinfo binary. Is this broken currently?

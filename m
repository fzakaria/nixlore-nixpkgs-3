From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gccemacs packaging
Date: Sat, 09 May 2020 16:09:55 +0000
Message-ID: <87400.c626198740@nixpkgs.nixlore.dev>
In-Reply-To: <87400@nixpkgs.nixlore.dev>
References: <87400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87400#issuecomment-626198740
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the [emacs overlay](https://github.com/nix-community/emacs-overlay) is a better place for this package until there is a stable release. 

There we already have infrastructure to keep things automatically up to date and we don't have to pollute nixpkgs with highly experimental packages.

Also we have a [Hydra instance](https://hydra.nix-community.org/project/emacs-overlay) pushing to the [nix-community binary cache](https://nix-community.org/#binary-cache).

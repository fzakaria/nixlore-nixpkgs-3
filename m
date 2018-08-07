From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Tue, 07 Aug 2018 21:42:36 +0000
Message-ID: <43282.c411212331@nixpkgs.nixlore.dev>
In-Reply-To: <43282@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#issuecomment-411212331
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice for them to be built into the nixpkgs docs

Care to elaborate? I just followed the convention to use `meta.doc` for module-specific documentation which will be rendered into the NixOS manual and I don't understand ATM why it's preferable to put it into the `nixpkgs` docs.

> And as far as I know, all of the things in this document apply more generally to zsh, there's nothing oh-my-zsh specific, so I think this should be changed to reflect that.

Well, plugins are mostly oh-my-zsh specific and many (third-party) themes explicirtly depend on oh-my-zsh. I mentioned that packages should be kept compatible with zsh-only setups (if possible), but I'll re-read the paragraphs and think where we can make this more explicit.

However I'll wait with this until we have decided whether or not to move the docs to `nixpkgs` to finish all of this in a single iteration :)

From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.taffybar: Fix compilation with ghc882
Date: Mon, 02 Mar 2020 07:11:16 +0000
Message-ID: <81436.c593254077@nixpkgs.nixlore.dev>
In-Reply-To: <81436@nixpkgs.nixlore.dev>
References: <81436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81436#issuecomment-593254077
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So basically whether or not they are actually unbroken is really only checked when @peti runs the Regen?

I just have a feeling that because I'm unbreaking 4 different packages and that taffybar depends on them (transitively), something is likely to go wrong in that chain.

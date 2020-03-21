From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: update bootstrap 8.6.3 -> 8.6.5, add aarch64 support
Date: Sat, 21 Mar 2020 08:48:59 +0000
Message-ID: <83048.c602015307@nixpkgs.nixlore.dev>
In-Reply-To: <83048@nixpkgs.nixlore.dev>
References: <83048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83048#issuecomment-602015307
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `ghc` was able to be built with the new bootstrap GHC, so I'd say this looks good.

Let's see if lens can be built as well:

@GrahamcOfBorg build haskellPackages.lens

---------------------------------------

@thefloweringash Okay, that sounds good.

I think you're right, this should probably go to the `haskell-updates` branch?  Can you do that rebase?

After that, how about giving this 1 week for other people to review it, and if nobody has anything bad to say about it, I'll merge it in.  Please ping me in 1 week if there has been no activity.

Also, cc @matthewbauer and @Ericson2314, who occasionally contribute to the GHC derivation.

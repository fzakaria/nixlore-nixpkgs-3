From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-wreq: fix on GHC 7.10.1
Date: Fri, 08 May 2015 22:34:43 +0000
Message-ID: <7766.c100386435@nixpkgs.nixlore.dev>
In-Reply-To: <7766@nixpkgs.nixlore.dev>
References: <7766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7766#issuecomment-100386435
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm worried that the fact that builds of `wreq` "just work" in Nixpkgs may lead to surprising results when someone who uses Nix for Haskell development bases his application on `wreq`, uploads the code to Hackage, and then receives weird bug reports from people who can't build the app for reasons that the author cannot easily reproduce.

I realize that this is a complex subject, and we should probably have more mature policies with regard to those questions than we currently do. It's quite possible that other users don't share my concerns and are quite happy to deviate from Hackage if that means stuff just works. I'm just not sure how to get such a policy-making process going? Trying to solve this via a mailing list thread feels like an endeavor that's not very likely to get anywhere. But what's the alternative?

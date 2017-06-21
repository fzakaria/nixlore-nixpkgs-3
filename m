From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim is not compiled with clipboard support
Date: Wed, 21 Jun 2017 10:20:43 +0000
Message-ID: <26726.c310035780@nixpkgs.nixlore.dev>
In-Reply-To: <26726@nixpkgs.nixlore.dev>
References: <26726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26726#issuecomment-310035780
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe it was intentional that the default vim doesn't depend on X.

That there should be no runtime dependency is very clear to me.

Regarding build time dependencies I suppose one could argue both ways, and I'm certainly not going to be the one to take that decision.

Is it possible to express the following in the nix language: "this package has a build dependency to X if X is present on the system"? (or indeed: is it possible to express this in any language?)

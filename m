From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Work on Haskell GHC wrapping.
Date: Fri, 10 Oct 2014 16:34:37 +0000
Message-ID: <4455.c58680887@nixpkgs.nixlore.dev>
In-Reply-To: <4455@nixpkgs.nixlore.dev>
References: <4455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4455#issuecomment-58680887
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be better, really, to break this patch into smaller ones that can be approached step by step. This is just too much for me to review. All I can say so far is that I am no fan of the approach to use the same builder for different types of compilers (i.e. haste and ghc). This adds a lot of complexity to the builder and to the package set, which is too complex already and should become _simpler_ in the future, not more complicated, if we want to have a chance to maintain it.

From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: fix + add multinomials 1.3 + coqeal 1.0.0
Date: Wed, 05 Jun 2019 09:16:47 +0000
Message-ID: <62718.c499005589@nixpkgs.nixlore.dev>
In-Reply-To: <62718@nixpkgs.nixlore.dev>
References: <62718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62718#issuecomment-499005589
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also (unrelated to this PR, I guess, but worth mentioning), the naming is wrong: this `mathcomp-analysis` package is named “coq8.8-mathcomp” and has version “1.7.0-analysis-0.1.0”.

I could not reproduce this,
> nix-repl> with import ./. {}; coqPackages.mathcomp-analysis.name

and all the variants I could think of give the right versions.

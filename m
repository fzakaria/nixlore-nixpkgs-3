From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod shouldn't pull in emacs by default
Date: Wed, 14 Jan 2015 10:58:05 +0000
Message-ID: <4561.c69900163@nixpkgs.nixlore.dev>
In-Reply-To: <4561@nixpkgs.nixlore.dev>
References: <4561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4561#issuecomment-69900163
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this issue because it's been inactive for a couple of months.

The Haskell NG packages set allows for creating a derived version of the normal `ghc-mod` expression`, say`ghc-mod-vim`, that doesn't have`emacs`in its`buildTools` attribute. If anyone is up to the task, please submit a PR with a patch (or re-open this issue, if you care deeply enough).

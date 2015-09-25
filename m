From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-packages: elpy init at 1.9.0 + deps (yasnippet, etc...)
Date: Fri, 25 Sep 2015 11:45:13 +0000
Message-ID: <10043.c143193744@nixpkgs.nixlore.dev>
In-Reply-To: <10043@nixpkgs.nixlore.dev>
References: <10043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10043#issuecomment-143193744
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Thanks!

> 1) In the future just push those changes into the branch, I had to copy-paste them by hand :(

Right!

2) I think this works: https://github.com/ardumont/nixpkgs/compare/init-elpy+deps...oxij:elpy-pull?expand=1

I confirm it works (still from build stand point).
The immediate difference i see between your tryouts and mine is that I used `melpaBuild` and `fetchFromGithub`... (here it's with `fetchurl`).
Still, many many thanks!

Off with testing runtime :D 

Cheers,

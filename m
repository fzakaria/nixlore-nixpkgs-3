From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-mac causes `nix-store --optimise` to fail
Date: Thu, 29 Jun 2017 03:15:32 +0000
Message-ID: <25819.c311851053@nixpkgs.nixlore.dev>
In-Reply-To: <25819@nixpkgs.nixlore.dev>
References: <25819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25819#issuecomment-311851053
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... interesting, I just found this unanswered stack exchange post:

https://apple.stackexchange.com/questions/202780/why-can-i-not-make-a-hard-link-to-pkginfo

and more links:
https://groups.google.com/a/continuum.io/forum/#!topic/anaconda/CB0zClGfh3c
https://mjtsai.com/blog/2016/07/22/xcode-8-illegal-hard-links-prevent-cloning/

My recommendation is to move this over to a NixOS/nix issue because I think this will happen wirh any application bundle.

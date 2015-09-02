From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Wed, 02 Sep 2015 16:15:11 +0000
Message-ID: <287.c137149006@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-137149006
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to build some documents of mine with the new `texlive`. Impressive work, I should say! My personal wishlist (overlapping with your TODO) would be:
1. Fix `xelatex` problems with fonts
2. Package `latexmk` properly (I suppose this would involve just a `makeWrapper` to `/bin` with a proper `PATH`)
3. Package `biber`

EDIT: I cannot avoid mentioning that I particularly liked the granularity (I've ended up with a nice list of packages my document needs inside a `combine`)

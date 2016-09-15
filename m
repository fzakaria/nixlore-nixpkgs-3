From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init mandoc at 1.13.4 & replace groff with it in libedit and bsdbuild
Date: Thu, 15 Sep 2016 16:22:15 +0000
Message-ID: <18619.c247377468@nixpkgs.nixlore.dev>
In-Reply-To: <18619@nixpkgs.nixlore.dev>
References: <18619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18619#issuecomment-247377468
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas I didn't try nox since the changes were limited to build time docs of specific packages... I didn't know about _man-pages.xml_ :/

I'll change this to WIP until I can figure this out I guess :/

@garbas travis-nox-review-pr.sh doesn't work for me while `nox-review pr 18619` tries to recompile the whole world :/

Oh, and I have no clue what's wrong with haskell's cryptonite. I figured it's unrelated...

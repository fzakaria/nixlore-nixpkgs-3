From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Submit/cups update
Date: Wed, 13 Nov 2013 18:38:34 +0000
Message-ID: <1120.c28420931@nixpkgs.nixlore.dev>
In-Reply-To: <1120@nixpkgs.nixlore.dev>
References: <1120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1120#issuecomment-28420931
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) Why do I "keep sending pull requests"? Because my pull requests do solve
problems thus I think they could be useful to others.
Rewriting the versionedDerivation could be done in 5min.
Coming up with the patch and testing that printing pdf files work (tool chain
changed) has been more work.

I consider fixing the remaining issues more important:
- make print ps files work
- make printing test pages work
- think about whether we want to support older / newer cups for a
  while and how to do so) more important.

Compared to this the versionedDerivation usage is peanuts.
I also find a general discussion about whether nix language is powerful enough compared to guix more important. But that's my view - of course I'm fine with you having a different view.

2)
Arguments like "you always" are bad style and unfair. Give references.
"you don't seem to value other people's opinion"
The simple "firebird service" is a counter example. I did listen.
A second proof that I do listen to what you do can be found in my reply
on the mailinglist pointing to your Haskell library. I'm not ignoring you nor
your words. I do make a difference between "is important" and "is not important
enough to care about at the moment"

So I don't think this is most important issue about nixos/nixpkgs/...
Anyway I've added this issue to this wiki page. So consider taking the time
adding your arguments why you feel bad about using versionedDerivation in such
simple cases. This way we have a pro/con list to refer to in the future:
https://nixos.org/wiki/Open_issues:derivation_styles

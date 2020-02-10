From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Mon, 10 Feb 2020 16:01:42 +0000
Message-ID: <79115.c584195642@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-584195642
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> This PR is now a perfect example of what "an abuse of commit rights" means.
>
> Seems we disagree on that statement. This has been reviewed by multiple people in the community, and the majority seems to have agreed on it.

As far as I can see, there are at least as many people disagreeing with this as agreeing:

- explicitly directly against are me and @7c6f434c,
- against as a consequence of #77507 are @joachifm, and, I assume, @vcunat and @ahiaao,
- also, maybe, @dtzWill, judging from the reaction to the SLNOS branch.

> Good luck with maintaining that branch.

Thanks. But if this is meant to be sarcasm, then let me remind you that SLNOS was made in 2017, ATM it has >500 patches on top of Nixpkgs, a lot of those are reverts, and somehow we manage to maintain them without much fuss. In practice, Nixpkgs, and especially NixOS, just doesn't _change_ all that much (outside of some people removing old useful stuff zealously without technical reasons for it).

> As explained in the other PR, we're still happy to reintroduce a well-maintained patchset introducing something more software-freedom-friendly icecat-like, or a NixOS-optimized Tor Browser, if it doesn't cause too much maintenance burden to the regular firefox package

Ha-ha, again. Above I meticulously explained (several times) that your method of "lessening the burden" just could not work if we are to have those packages. You can't have an expression that supports all those build options without actually maintaining them. This is not Equestria, this is real life.

> and in the case of tor-browser, doesn't have questionable fingerprinting counter-measurements.

More FUD, again.

> disrespectful

At least now it is not "violent" now. What adjective would you use for the next level of definition inlining, I wonder.

The argument for these changes "is based on demonstrably incorrect technical reasoning and contradictory requirements" => "makes absolutely no sense" => "is utterly senseless" ("disrespectful") => "is [CENSORED]" ("violent!")

The meaning does not change.

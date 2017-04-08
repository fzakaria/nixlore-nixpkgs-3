From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it still worth splitting up gcc/gfortran/etc. into completely separate derivations?
Date: Sat, 08 Apr 2017 15:09:47 +0000
Message-ID: <24708.c292723922@nixpkgs.nixlore.dev>
In-Reply-To: <24708@nixpkgs.nixlore.dev>
References: <24708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24708#issuecomment-292723922
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Basically, you now have a hypothesis that there might be a way to do "X", because there is "a ton of stuff " which you claim is built unnecessarily (i.e. contains repeated work). 

I don't like such existential statements. If someone were to get at the same level of knowledge as you are on this issue, this person would first need to build the projects you are talking about and find what is actually overlapping. You claim things as if they are facts, but for me they are just unproven assertions, even though I could imagine your statements to be true.

So, first provide prove that some other system configuration does not suffer from this problem with numbers (takes X seconds using Debian 8 to build package foo with all features on a particular machine) vs Y, Y >> X on Nix. If that cannot be established, I don't see why this issue is here instead of in the bug tracker of upstream. 

The way I see it is that you want to do things before you have the infrastructure available to solve them. I.e., try to walk first, before you run a marathon.

Regarding 1., I think all issues opened should have been well considered before creating a new issue. 

Regarding 2., you are now saying that if you have done a lot of other useful work on Nix  that it's then OK to break the rule to think about something before asking a question. I don't think I need to explain how this is not social. I also don't think that the community at large is building gcc all day long; it's a specialized use, but that's a separate issue.

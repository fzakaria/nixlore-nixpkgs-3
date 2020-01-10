From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 79: mupdf-1.14.0: 1 advisory
Date: Fri, 10 Jan 2020 11:59:28 +0000
Message-ID: <76007.c573008233@nixpkgs.nixlore.dev>
In-Reply-To: <76007@nixpkgs.nixlore.dev>
References: <76007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76007#issuecomment-573008233
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'd like to pick this up, but it's probably the wrong place for a more foundational discussion.

We (the Flying Circus, where @ckauhaus is also working) are interested in maintaining selected branches for a longer time. We would like to do that in a way that integrates with the community. Our experience is that we need a lot longer cycle than the semi-annual releases to get everything on our platform ported, checked out and integrated with customer applications. At the moment we're in the process of rolling out all customers with the 19.03 branch after which (we expect to be done in June) we'll likely pick up the 20.09 release which then might get bumped during development to the 21.03. 

We have done long term maintenance of security updates on the 15.09 branch in our fork but we'd prefer to not do that and have things more visible. We're happy to engage with the community and contribute to security updates on newer branches but would like if we could also invite people to help maintaining older branches if they are interested.

@ckauhaus is leading most of that discussion but I'm happy to give more background about our longer term interests and experiences. We currently run around 500 VMs with customer-specific applications which do require a bit of care when upgrading things.

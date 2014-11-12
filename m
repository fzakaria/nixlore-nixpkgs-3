From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grsecurity: add GRKERNSEC_DENYUSB option (disabled by default)
Date: Wed, 12 Nov 2014 05:14:54 +0000
Message-ID: <4938.c62671464@nixpkgs.nixlore.dev>
In-Reply-To: <4938@nixpkgs.nixlore.dev>
References: <4938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4938#issuecomment-62671464
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding it, but disabling it by default is probably the way to go IMO. For features like this I think they tend to reside on the side of "paranoid, and optionally available".

OTOH, I'm not sure about accessibility... I've been thinking that the grsecurity page on the NixOS wiki really needs an overhaul at this point. It can mention things like this with pretty clear ramifications for people who care - or it can even reference the actual grsecurity wikibook pages. Alternatively, a 'high security mode' may be worth mentioning in the manual itself. I haven't decided if the grsecurity work merits a special section, however.

/cc @wizeman who may have more coherent thoughts about this; I've been in limbo for the past while and not able to tidy up my grsec work as much as I'd have liked.

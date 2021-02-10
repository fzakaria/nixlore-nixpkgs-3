From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a solution to distribute `mongodb` despite its license restrictions
Date: Wed, 10 Feb 2021 18:46:23 +0000
Message-ID: <83433.c776928983@nixpkgs.nixlore.dev>
In-Reply-To: <83433@nixpkgs.nixlore.dev>
References: <83433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83433#issuecomment-776928983
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is the SSPL considered unfree?

[It's the AGPL with one extra/modified term](https://webassets.mongodb.com/_com_assets/legal/SSPL-compared-to-AGPL.pdf) which forces a hoster of the licensed software to make their modifications available.

Offering a service is the SaaS equivalent of providing a binary for locally-run software; all this does is bring being offered the software as a service on the same level as being offered the software as a binary.

It's *more* copyleft than the GPL.

The only worrying bit from my non-legal-expert perspective is that it also demands making the source code of *all* other software needed to offer the service available which seems a bit too far reaching but, again, if anything, this is only an expansion of the GPL's infectiousness.

Heck, it should even be GPL compatible since all it does is give the user additional permissions which is explicitly allowed by the GPL. IANAL though.

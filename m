From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new: 4 extra test/examples for the apache redwax modules
Date: Sun, 22 Dec 2024 16:04:00 +0000
Message-ID: <82657.c2558503319@nixpkgs.nixlore.dev>
In-Reply-To: <82657@nixpkgs.nixlore.dev>
References: <82657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82657#issuecomment-2558503319
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think you need to add these to the test list too.
> 
> Happy to do so - but that means we're opening ports and what not during a build -- that is generally what people would expect ?

Nope

You define the test as you did then you add to the test list so we can run them using the automations. Without adding to the list we can't run them at all without modifying the code.

From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM gone in 18.09?
Date: Sun, 07 Oct 2018 04:42:18 +0000
Message-ID: <47760.c427625466@nixpkgs.nixlore.dev>
In-Reply-To: <47760@nixpkgs.nixlore.dev>
References: <47760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47760#issuecomment-427625466
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has nothing to do with batteries - I'm using this on a desktop that I suspend every evening (and a laptop that gets suspended several times a day). I didn't do anything to enable it.

> For a good desktop experience in releases, there should be a test that makes sure that all the basics are there. Not sure how you fake the existence of a battery in a VM, but that is possible, IIRC. Longterm it's probably best to cooperate with the Plasma5 developers to make them write such tests. Is there any contact with the Plasma5 community from the NixOS side?

@ttuegel has been the one doing most of the KDE/Qt work but I have no idea to what extent he coordinates with upstream.

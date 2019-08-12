From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Mon, 12 Aug 2019 21:02:07 +0000
Message-ID: <63863.c520594038@nixpkgs.nixlore.dev>
In-Reply-To: <63863@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#issuecomment-520594038
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream released 0.3.6 last week and I am hoping to find time this week to update the package.

> I don't have a good understanding of nixos conventions or style regarding whether any of that actually matters (e.g. is polluting /etc bad or do plenty of other modules do it too?)

I'm in the same boat.  I observed that other NixOS modules put things in /etc and did so too.

> Also, what was the reason for meta.platforms being removed?

That was an accident.  Thanks for catching it.

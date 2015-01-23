From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Fully declarative modules
Date: Fri, 23 Jan 2015 18:14:01 +0000
Message-ID: <2563.c71237240@nixpkgs.nixlore.dev>
In-Reply-To: <2563@nixpkgs.nixlore.dev>
References: <2563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2563#issuecomment-71237240
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, that boils down to my point earlier:

>  but I think there's a fairly widespread sense (perhaps unjustified!) that we shouldn't be making deep changes to things like this without @edolstra's approval.

I think I'm credible in some things and not in others. I like what this PR claims to do, but I don't know if it does it in a good way, so I don't feel like it would be right for me to merge it. I do trust @shlevy's judgment in general, but I also don't know if I'm credible in knowing who to trust, so the same concern applies :smile: 

Anyway, I'd be happy with a decision structure like the one you're proposing, but I think there should be an explicit statement somewhere (from @edolstra or @rbvermaa) that that's how they want to run the project. I haven't seen such a thing (is there one?), so I default to being fairly cautious, and have observed quite a few other people doing the same.

Note that my observation is about caution around _deep_ changes to how nix/nixpkgs/nixos work, not daily packages. I'm not at all paranoid about merging an update to package `abcd` :smile:, and don't think other committers are either.

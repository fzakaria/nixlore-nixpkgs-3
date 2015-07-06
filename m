From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Better Ruby/Bundler infrastructure
Date: Mon, 06 Jul 2015 18:25:21 +0000
Message-ID: <8612.c118946775@nixpkgs.nixlore.dev>
In-Reply-To: <8612@nixpkgs.nixlore.dev>
References: <8612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8612#issuecomment-118946775
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't this cause a complete rebuild of the ruby stuff in nixpkgs?

Yes, granted we don't have too many ruby packages at the moment.

> Will this be merged before or after the next nixos release? Maybe cc @lethalman or someone?

Given that we haven't split off a new branch for the impending release, I'll wait. Do we have a time in mind to branch off? If it's a couple weeks out, it might be worth while getting this into the next release. I'll plan on waiting though, unless someone here gives the thumbs up.

> Please provide more information in your commit message. At the moment, it is as helpful as "Changes" or "Fixes" - You could paste in the mail from the mailinglist, at least.

Absolutely - I intended to amend the message before merging.

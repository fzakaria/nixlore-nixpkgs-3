From: "U007D" <U007D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Mon, 04 Sep 2017 14:41:22 +0000
Message-ID: <17126.c326978862@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-326978862
X-GitHub-Login: U007D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is me.  Right now.  After a couple of hours I did stumble across `nixpkgs.config.allowUnfree = true;`, but even after adding it to my configuration.nix, I still cannot get nix-env to show me all packages (eg. `google-chrome` is nowhere to be found), and I still don't know why (even after reading this thread, unfortunately).

I can't claim to understand why "the FOSS contingent" would object to unfree software being shown under an Unfree heading. I'll just accept that this is a thing.

What would help me right now, and users like me in the future is for the tool to behave as it does, with a note (make it silenceable if the experts don't want to see the reminder) stating that unfree software is not being shown **and the step(s) required to show them**.  No kidding--I have read through most of the chapters of the manual (everything through ch. 12, and browsed the rest) and see no mention of how to list *all* (including unfree) packages.

Do a find in your browser on https://nixos.org/nixos/manual/index.html right now, and you'll find there is *no mention* of `allowUnfree` anywhere on the page!

I'm 3 hours into my quest now, and still without a solution.  NixOS is a great idea, but easily fixable issues like this make the initial experience tough to stick with.  Lucky I'm stubborn, I guess... ;)

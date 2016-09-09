From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix.optimise service
Date: Fri, 09 Sep 2016 02:00:23 +0000
Message-ID: <18378.c245796954@nixpkgs.nixlore.dev>
In-Reply-To: <18378@nixpkgs.nixlore.dev>
References: <18378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18378#issuecomment-245796954
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the documentation does not say _anything_ about when `auto-optimise-store` will occur.  Does it piggy-back on other nix operations, run in some systemd timer, ... ?

That said, I did not know about that option -- or indeed, even the existence of `nix.conf` -- when I implemented this.  Still a bit of a nix newbie, I guess.  :)

Since it looks like this pull req is currently losing the thumbs-up "vote" 5-2, I'm okay if we want to close it.  If we want to keep it open, it seems we should at least include a cross-link in the docs, linking this new `nix.optimise` service with `auto-optimise-store` in `nix.conf` -- that way anyone who runs across either one will be sure to know about the existence of both options.  :)

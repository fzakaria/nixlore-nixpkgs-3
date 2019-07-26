From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added database from vim-awesome
Date: Fri, 26 Jul 2019 17:52:34 +0000
Message-ID: <61118.c515543531@nixpkgs.nixlore.dev>
In-Reply-To: <61118@nixpkgs.nixlore.dev>
References: <61118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61118#issuecomment-515543531
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also not entirely sure we want this. Up until now our criterion for inclusion was "at least on person wants it bad enough to make a PR" and I think that has worked pretty well. At least it guarantees that one person has verified it actually works.

If we just automatically add a bunch of plugins, some of which aren't even plugins as @Mic92 has pointed out, that could cost users some time when a plugin doesn't work and they assume the issue is on their side. It will also add overhead for automated updates and bigger diffs.

I don't think its necessarily horrible, I'm just not quite convinced that the added value outweights the added inconvenience. I'm not blocking this, if anyone with permission (including @teto of course) thinks this should be merged, that is fine by me.

I'd feel better about this if it was maybe just the top-ranking plugins and every plugin was verified at least somewhat.

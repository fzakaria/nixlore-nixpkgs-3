From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clean up branches
Date: Mon, 12 Mar 2018 16:15:56 +0000
Message-ID: <36755.c372367957@nixpkgs.nixlore.dev>
In-Reply-To: <36755@nixpkgs.nixlore.dev>
References: <36755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36755#issuecomment-372367957
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Branches referenced by papers make sense to be in the "stable" set, though I agree for a specific publication a tag makes more sense.

For now, if we can't agree on deletion what I'd like to do is prohibit all new branches except release branches and master, put branch protection on all branches, and make a new repo for the ephemeral work. I'd ideally like to move all the current "stale" branches somewhere outside of the main repo, but I understand if retroactive moves are a problem due to link stability.

Who has admin access to the repo to turn on protection on the branches we have?

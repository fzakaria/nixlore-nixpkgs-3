From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: tag all channel releases in nixpkgs-channels repo (example: nixos-unstable-20160122-1505)
Date: Fri, 22 Jan 2016 16:18:12 +0000
Message-ID: <12548.c173966070@nixpkgs.nixlore.dev>
In-Reply-To: <12548@nixpkgs.nixlore.dev>
References: <12548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12548#issuecomment-173966070
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra,

> .. and cache.nixos.org does get GC'ed

I heard somewhere that so far this had not happened so old versions are still available?

> The Git revisions for channel releases are available in the git-revision directory of each release

For unstable (https://nixos.org/releases/nixos/unstable/) it seems to go back a handful of releases (and then there are older releases in there but I'm not sure how they were selected?)

For releases that have been garbage collected, would it be useful to rename the tag from `nixos-unstable-XYZ` to `nixos-unstable-XYZ-deleted` this way we still have a record of the commit id but it's clear that it's not longer in the cache?

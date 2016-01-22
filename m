From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suggestion: tag all channel releases in nixpkgs-channels repo (example: nixos-unstable-20160122-1505)
Date: Fri, 22 Jan 2016 15:16:49 +0000
Message-ID: <12548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12548
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great if hydra could `git tag` channel releases in the `nixpkgs-channels` repo as `nixos-unstable-YYYYMMDD-HHMM`.

Pros:
- Would make it possible to check out old channel releases (maybe while bisecting for a bug) without having to rebuild the world when, just a few commits away, all the binaries are in the cache. As far as I'm aware there is no way to find old commit ids for which channels were released

Cons:
- Can't see any other than it requires a little bit of work?

I'm happy to do the work if someone who understands what needs to be done provides guidance. 

Also it would be great if we backpopulate said tags for past channel releases provided the required information still exists (maybe with some log grepping?)

Thoughts/comments?

cc // @FRidh @domenkozar @cillianderoiste @matthiasbeyer

**_EDITED:**_ originally suggested tagging directly in `nixpkgs` rather than `nixpkgs-channels`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12548

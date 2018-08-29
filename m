From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 29 Aug 2018 16:54:46 +0000
Message-ID: <45717.c417025940@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-417025940
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij I've actually just started writing an RFC for deprecation a few days ago :). And in it I indeed talk about such a two-step deprecation. I will hopefully be able to finish the first draft in a week or so.

I'm also in favor of improving the codebase, removing old code and naming things properly. If we don't allow for that, nixpkgs will have one more factor contributing to its messiness. Even if the time until eventual removal is long, that's still better than keeping old stuff around forever. It's however also important to not break external code, so a smooth deprecation path should be encouraged, which is what my RFC will be about.

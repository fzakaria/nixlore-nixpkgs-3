From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Fri, 12 Jun 2015 17:05:58 +0000
Message-ID: <8299.c111558985@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-111558985
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@retrry Can you elaborate on the issues? It would be very nice to hear more from someone who has actually used Steam without a runtime. Did things break over time often? What kinds of workarounds (patches to existing libraries needed, old versions, something else)?

I would have been mostly on the opt-in side if not one thing -- our problems with sound and LD_PRELOAD-based workarounds which don't always work too, so I'm wavering. Have you encountered something like that?

On a side note, other game distributors (which I prefer when they offer no-DRM versions) de-facto assume Steam Runtime-like platform now, so if we make sufficiently compatible environment, we could make some kind of patcher/runner for those games.

EDIT: I'm sufficiently exhausted with all those exams that I've forgotten that I had already done something like this for my games with chrootenv -- https://nixos.org/wiki/FHS_environments

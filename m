From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Thu, 31 Dec 2026 00:36:10 +0000
Message-ID: <609195.c8239494055@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8239494055
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. opened [release.nix: clean up channel blockers and add reasons](https://github.com/NixOS/nixpkgs/pull/588573/changes/2733a44bbd5bc983da21111a37d9c8689778c0fa)
> 
> 2. took no real feedback, nor did you provide time to address feedback even if there had been any, and provided no reasons for the removal of `devenv`?

As far as i can see, feedback was given and addressed.

> 5. notably, you also left programs like `audacity` in the blocking changeset, despite `devenv` affecting a considerably larger portion of the target NixOS audience than a program like `audacity`

Please see the code comment right above it. It is a stable choice to ensure Qt builds. Same goes for Inkscape for GTK.

> 
> 3. you...seemingly also the removal of `cachix`, which is one of the primary public free caching mechanisms within the entire nixOS community
> 
> 4. denied restoring `devenv` based on...seemingly nothing? grounded in current NixOS governance / nixpkgs maintenance policies?
> 
> (...)
> 6. ignored the fact that `devenv` is a real project with a non-trivial number of active users, who will _very much notice_ if the project breaks, which will reflect poorly on `nix` and nixpkgs, rather than `devenv` itself?

Reasons why they didn't and don't belong are given aplenty here.

> respectfully, what is going through your head right now? do you _want_ users who trust your package set? and your releases? and if so...what on earth are you thinking?

IMO prepending "respectfully" doesn't excuse such statements 

YSK that Domen has a record of misconduct which is well documented here: https://github.com/NixOS/nixpkgs-committers/pull/162

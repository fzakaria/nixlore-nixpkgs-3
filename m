From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Carnix: 0.7.2 -> 0.8.10
Date: Thu, 18 Oct 2018 17:36:30 +0000
Message-ID: <40587.c431097330@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587#issuecomment-431097330
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This and https://github.com/NixOS/nixpkgs/pull/39317 have been sitting around for quite a while.
Would it be possible to merge this if we fixed the conflicts, even if it may create a few larger derivations for now? Carnix is now up to 0.8.5 so we may want to include that.

There are major bug fixes in both, that are necessary for building other packages (e.g. xi-editor requires the fix for local crates).

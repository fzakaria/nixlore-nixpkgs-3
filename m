From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Elm: fix "Map.! when compiling with --debug"
Date: Sat, 18 May 2019 19:54:54 +0000
Message-ID: <61680.c493702964@nixpkgs.nixlore.dev>
In-Reply-To: <61680@nixpkgs.nixlore.dev>
References: <61680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61680#issuecomment-493702964
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. I have no push access to Nixpkgs but I'd like to provide a first review to help committers.

Could you provide some more information about the bug you want to fix, e.g. an upstream ticket? Could you also list under "Things done", how you regenerated that `versions.dat` file? Is the change of `versions.dat` a requirement for fixing the bug or could it be left out to be applied later with a version bump of `elm`?

I noticed that neither of the two proposed patches are merged upstream yet. Personally I'd have a better feeling if they would be. Any chance that happens soon?

Also: 
@GrahamcOfBorg build elmPackages.elm

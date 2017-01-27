From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add a script that "diffs" nix environment generations
Date: Fri, 27 Jan 2017 14:28:53 +0000
Message-ID: <22156.c275677349@nixpkgs.nixlore.dev>
In-Reply-To: <22156@nixpkgs.nixlore.dev>
References: <22156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22156#issuecomment-275677349
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No preference re:default generations, although that's mostly because I can't think of reasonable defaults :).

Maybe make the 'to' generation optional, defaulting to the current one?


Also-- don't suppose this could also be used for diff'ing NixOS generations?
If that's not a problem, I think there'd be a moderate amount of interest in some way to combine "nixos-rebuild build --upgrade && nix-diff.sh $JUST_BUILT_GENERATION $CURRENT_SYSTEM && prompt_if_should_attempt_to_do_nixos-rebuild-switch" O:).

... Sorry for the feature creep suggestions but just thinking out loud a bit.

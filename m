From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gist: 4.3.0 -> 4.4.2
Date: Wed, 11 Nov 2015 11:10:52 +0000
Message-ID: <10871.c155738159@nixpkgs.nixlore.dev>
In-Reply-To: <10871@nixpkgs.nixlore.dev>
References: <10871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10871#issuecomment-155738159
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar it's not a regression from before, just an observation that all derivation built with bundlerEnv have a top-level Gemfile. When installing two such packages using `nix-env -i` it complains that the Gemfile already exists and one packages needs to be prioritised.

tldr; just ignore my comment, the PR is good to merge

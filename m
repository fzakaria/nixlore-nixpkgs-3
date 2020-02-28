From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hg-evolve: enable doCheck
Date: Fri, 28 Feb 2020 21:02:10 +0000
Message-ID: <81320.c592726467@nixpkgs.nixlore.dev>
In-Reply-To: <81320@nixpkgs.nixlore.dev>
References: <81320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81320#issuecomment-592726467
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure what to do about the `grahamcofborg-eval-nixpkgs-unstable-jobset` failure, building the package locally, and calling `nixpkgs-review` locally works.
Command I used to run `nixpkgs-review` locally: 
`nix-shell -p nixpkgs-review --run "nixpkgs-review rev hg-evolve-enable-checkPhase -p python3Packages.hg-evolve"`

From: "sevanspowell" <sevanspowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix tests
Date: Thu, 31 Oct 2019 09:52:13 +0000
Message-ID: <71967.c548291538@nixpkgs.nixlore.dev>
In-Reply-To: <71967@nixpkgs.nixlore.dev>
References: <71967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71967#issuecomment-548291538
X-GitHub-Login: sevanspowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we're pretty much ready to go.

@peti, I've followed your video on regenerating the haskell package-set for Nix and used it to mark these now fixed packages as unbroken in hackage-packages.nix. What's the typical workflow for a PR? Do we mark the packages as unbroken in configuration-hackage2nix.yaml and leave it at that, or do we submit a "hackage-packages.nix: automatic Haskell package set update" commit as part of the PR?

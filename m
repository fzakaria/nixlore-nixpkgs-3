From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Fix AArch64 build
Date: Fri, 28 Feb 2020 16:28:11 +0000
Message-ID: <81211.c592589990@nixpkgs.nixlore.dev>
In-Reply-To: <81211@nixpkgs.nixlore.dev>
References: <81211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81211#issuecomment-592589990
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir does the other patch apply? I assumed it didn't for aarch64, though I could have been wrong. I assumed only because ESR is relatively old, and I assumed the same patch wouldn't apply for the range ESR→stable. I'll check.

@thefloweringash this was built on the community builder. I asked about SRI hashes on #nixos-dev but had no clear answer as to whether it should be used or not. This looks like a major issue. Is it tracked? It does require a new-enough nix, 2.2 from January 2019.

As far as the hash is concerned, I'll put an old basewhatever hash instead.

From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjph: 0.31.0 -> 0.33.0
Date: Wed, 30 Dec 2026 19:32:28 +0000
Message-ID: <566711.c8232288411@nixpkgs.nixlore.dev>
In-Reply-To: <566711@nixpkgs.nixlore.dev>
References: <566711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566711#issuecomment-8232288411
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openjph builds on all three major platforms. on recent master, im able to build both direct revdeps, as well as several of the packages which r-ryantm claims failed above. i frankly don't have the resources to build *all* of these right now (ive tried several times now, and got through half of the builds without failures, before my computer keeps OOMing even with -j1), but i think that's sufficient for me to be convinced. if this breaks anything, sorry, feel free to revert or whatnot.

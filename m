From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Tue, 31 Jul 2018 21:29:53 +0000
Message-ID: <44276.c409374217@nixpkgs.nixlore.dev>
In-Reply-To: <44276@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#issuecomment-409374217
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the advantage of having `graphiteVersion` instead of specifying the version for each package? Do they really need to be the same version? E.g., `graphite_api` seems to work even though it is at a different version.
I'm asking because specifying the version individually would allow us to include the graphite packages in batch upgrades.

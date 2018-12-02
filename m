From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to "determined the impact on package closure size"
Date: Sun, 02 Dec 2018 06:32:46 +0000
Message-ID: <51368.c443485311@nixpkgs.nixlore.dev>
In-Reply-To: <51368@nixpkgs.nixlore.dev>
References: <51368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51368#issuecomment-443485311
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitely something we should have tooling for, at least to facilitate these comparisons!

Hydra graphs package closures over time, FWIW O:).

I think this bullet might be intended to also include a more complicated notion of "does this update push some huge dependency into downstream packages that don't need it" -- which maybe tooling can help investigate as well? But that's a bit trickier.

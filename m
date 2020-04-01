From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos: default `environment.homeBinInPath` to false"
Date: Wed, 01 Apr 2020 18:30:32 +0000
Message-ID: <83881.c607418917@nixpkgs.nixlore.dev>
In-Reply-To: <83881@nixpkgs.nixlore.dev>
References: <83881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83881#issuecomment-607418917
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the flip side, people trying nixos might find it highly surprising that it's not there.

On the other hand, has the ship of non-surprising behaviour not already kinda sailed considering there's effectively no `/bin` or `/lib` either?

I mean, we have basically two options here:
1. Add another "difference with other distros" to the list, but a difference that is consistent with the NixOS design rationale.
2. Avoid differing from other distros for this one small bit, and then have to explain why this is an exception to the overall design rationale.

I feel like considering the circumstances, option 1 would probably be preferable?

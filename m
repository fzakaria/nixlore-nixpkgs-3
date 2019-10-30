From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Wine series3
Date: Wed, 30 Oct 2019 22:35:06 +0000
Message-ID: <71216.c548141338@nixpkgs.nixlore.dev>
In-Reply-To: <71216@nixpkgs.nixlore.dev>
References: <71216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71216#issuecomment-548141338
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't anything against adding series3 on its owns. But could we have simplified way, to inject any arbitrary wine version to build?  Or maybe maintain all released wine versions as NUR? (I remember situation, when some apps/games require specific wine version)?

(It also can help us maintain unstable/staging automatically, actually we can update them automatically on staging tag appear in their repo)

~~@angerman_ btw, why  stable 4.0 branch not solve your problems, if I understand their versioning policy, 4.0.x is a stabilization of 3.x, where 4.x (w/o zero) is a new features.~~

(I able to test only nixos/linux, not OSX)

From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Mon, 22 Aug 2016 12:35:03 +0000
Message-ID: <12895.c241399128@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-241399128
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra,

This branch has built fine with all tests passing here: http://hydra.nixos.org/build/38503032#tabs-constituents

FWIW I've also been running on it for 8 days without any hiccups.

It's being rebuilt in staging with glibc 2.24 and a bunch of other changes in `staging`: http://hydra.nixos.org/build/38892192#tabs-constituents

I am planning to merge it into `master` if there aren't any substantial issues with that build unless you let us know that you want more time to think/review/or if you or anyone else has concerns.

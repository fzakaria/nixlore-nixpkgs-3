From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hail: add patches to relax cabal dependencies
Date: Thu, 07 Nov 2019 15:10:08 +0000
Message-ID: <72923.c551120061@nixpkgs.nixlore.dev>
In-Reply-To: <72923@nixpkgs.nixlore.dev>
References: <72923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72923#issuecomment-551120061
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first patch is already merged to master, and the second patch is a PR that just needs to be merged. how about contacting @shlevy about this to have both patches in and then simply bumping `src` up to the latest commit on the master branch?

I would profit from this too, as we use hail in our intranet.

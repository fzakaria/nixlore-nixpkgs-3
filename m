From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: get rid of invalid `buildPhases` argument
Date: Wed, 08 Nov 2017 20:23:48 +0000
Message-ID: <31390.c342947747@nixpkgs.nixlore.dev>
In-Reply-To: <31390@nixpkgs.nixlore.dev>
References: <31390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31390#issuecomment-342947747
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin I think I should've been more precisely.

You mentioned that the `fixupPhase` should always be included and I've seen several packages using the `phases` argument where this wasn't the case, so I wanted to point out that this could/should be changed (however you're obviously right, dropping it might not be the best idea).

Furthermore I think it might be better if we do this in another PR :-)

From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GHC 8.6 fixes and bound relaxation
Date: Wed, 23 Jan 2019 20:51:55 +0000
Message-ID: <53680.c456961415@nixpkgs.nixlore.dev>
In-Reply-To: <53680@nixpkgs.nixlore.dev>
References: <53680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53680#issuecomment-456961415
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Thanks for the review. I never filed an upstream bug for `servant-docs`, since phadej, who is maintainer of tdigest and servant, doesn't push new versions or metadata revisions just to fix test depends. See https://github.com/phadej/tdigest/issues/30 . I can add an "until servant-0.whatever is released" comment instead?

As for the beam patches, I think I can make that work. I'll need to fiddle patchFlags, though.

From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ipython: add darwin-specific dependencies
Date: Wed, 07 Oct 2015 11:04:02 +0000
Message-ID: <10250.c146156023@nixpkgs.nixlore.dev>
In-Reply-To: <10250@nixpkgs.nixlore.dev>
References: <10250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10250#issuecomment-146156023
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Thanks, pulled out into separate commits now.

As for `appnope`, I've set `meta.platforms = platforms.darwin` - what does `disabled` do differently? There's one other use of `platforms.darwin` in python-packages.nix, and it doesn't use `disabled` for platform restrictions either.

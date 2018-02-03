From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [WIP] Proof of concept: Provide default libGL aliases
Date: Sat, 03 Feb 2018 16:52:31 +0000
Message-ID: <34461.c362832874@nixpkgs.nixlore.dev>
In-Reply-To: <34461@nixpkgs.nixlore.dev>
References: <34461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34461#issuecomment-362832874
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, OK, I like the `libGL` name, and it will finally fit even on Darwin;  now it's close before release, so that's the ideal time for larger renames.  This PR should be verified to rebuild zero packages &ndash; I can do that easily by `./maintainers/scripts/rebuild-amount.sh`.  I suppose we should keep the old names in `./aliases.nix` for now (one release cycle?).

Any other ideas/opinions before creating the mass-renaming commit?

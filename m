From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl-Module-Build-XSUtil: fix darwin build
Date: Mon, 10 Sep 2018 22:37:34 +0000
Message-ID: <46501.c420084433@nixpkgs.nixlore.dev>
In-Reply-To: <46501@nixpkgs.nixlore.dev>
References: <46501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46501#issuecomment-420084433
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picking from here: https://gist.github.com/samueldr/6ffc78608006aa22a8d7de292d062cb1#problematic-dependencies

@GrahamcOfBorg build freecell-solver perl528Packages.HTMLFormHandler perl522Packages.TestMagpie perl526Packages.CatalystRuntime perl524Packages.NetCoverArtArchive

Mix and matched between perls, except for freecell-solver.

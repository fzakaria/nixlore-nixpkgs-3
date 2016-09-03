From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsyslog: 8.17.0 -> 8.21.0
Date: Sat, 03 Sep 2016 05:06:33 +0000
Message-ID: <18243.c244527147@nixpkgs.nixlore.dev>
In-Reply-To: <18243@nixpkgs.nixlore.dev>
References: <18243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18243#issuecomment-244527147
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The one failure appears to be on the one building the full `nixpkgs` distribution: `./maintainers/scripts/travis-nox-review-pr.sh nixpkgs-verify nixpkgs-manual nixpkgs-tarball`

I believe this to be independent of this change. See my notes and testing for this package update.

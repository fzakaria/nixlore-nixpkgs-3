From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amarok: add last.fm support, bump version
Date: Sun, 14 Jun 2020 21:05:16 +0000
Message-ID: <88016.c643821997@nixpkgs.nixlore.dev>
In-Reply-To: <88016@nixpkgs.nixlore.dev>
References: <88016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88016#issuecomment-643821997
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Thanks. I pushed a commit that updates liblastfm to liblastfm-unstable-2019-08-23 (the latest master) and then applies that open PR's patch.

One more question -- should the `liblastfm` attribute in `all-packages.nix` be moved inside the Qt5 library list, in the `mkLibsForQt5` attribute? Not sure what the conventions are here.

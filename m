From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.black: 19.03b0 -> 19.10b0
Date: Sat, 09 Nov 2019 10:26:31 +0000
Message-ID: <73053.c552086847@nixpkgs.nixlore.dev>
In-Reply-To: <73053@nixpkgs.nixlore.dev>
References: <73053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73053#issuecomment-552086847
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pytest-black` pins specifically `19.03b`. There's a (stale) PR upstream but no movement in months: https://github.com/shopkeep/pytest-black/pull/29

`pytest-black` pins the version for reasons to do with Pipenv not playing nice with prerelease packages. I've patched this, since it shouldn't affect us - should I also push for this upstream?

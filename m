From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnircm: init at 1.1.1
Date: Sat, 26 Dec 2026 19:43:13 +0000
Message-ID: <607113.rc5062468138@nixpkgs.nixlore.dev>
In-Reply-To: <607113.patch.64717bbfe7d5@nixpkgs.nixlore.dev>
References: <607113@nixpkgs.nixlore.dev> <607113.patch.64717bbfe7d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607113#discussion_r5062468138
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226194313.E-Vs9ItabHH2uqNRcMya3HiKRZxe9Mi_PI6XHBlRs3k@z>

> diff --git a/pkgs/by-name/om/omnircm/package.nix b/pkgs/by-name/om/omnircm/package.nix

The installPhase itself can probably be removed. I don't see any instances of `dotnetInstallPhase` after a quick grep.

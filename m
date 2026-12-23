From: "pepethelis" <pepethelis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.arcmenu: 69.2 -> 70.0
Date: Wed, 23 Dec 2026 00:32:10 +0000
Message-ID: <588459.c7973512762@nixpkgs.nixlore.dev>
In-Reply-To: <588459@nixpkgs.nixlore.dev>
References: <588459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588459#issuecomment-7973512762
X-GitHub-Login: pepethelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on NixOS 26.11 (GNOME 51.1) by overriding `src` with exactly this version and hash: builds fine, nixpkgs' `fix_gmenu.patch` still applies, `metadata.json` lists shell versions 45–51, and ArcMenu loads and works in a GNOME 51 session (69.2 is disabled there as incompatible).

Since 26.11 ships GNOME 51, could this also get the `backport release-26.11` label?

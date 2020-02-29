From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deluge 2.0.3 and libtorrentRasterbar 1.2.5
Date: Sat, 29 Feb 2020 21:51:35 +0000
Message-ID: <77762.c592998293@nixpkgs.nixlore.dev>
In-Reply-To: <77762@nixpkgs.nixlore.dev>
References: <77762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77762#issuecomment-592998293
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icons are working as soon as I add `gnome3.adwaita-icon-theme` to my environment. That fixes icons in a lot of other apps and according to https://nixos.wiki/wiki/GNOME we are on our own to fix them if we're not actually using GNOME.

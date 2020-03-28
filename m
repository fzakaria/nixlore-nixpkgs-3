From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: xrdesktop packages & gnome-shell xrdesktop
Date: Sat, 28 Mar 2020 16:13:45 +0000
Message-ID: <83527.r383326150@nixpkgs.nixlore.dev>
In-Reply-To: <83527@nixpkgs.nixlore.dev>
References: <83527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83527#pullrequestreview-383326150
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You also want to include `meta` information for all the new derivations.

As an aside I'm also skeptical about patching gnome-shell in this way, probably better to make an override, but as @jtojnar said not sure if nixpkgs is the right place for that. `gnome-shell` and its reverse dependencies are fairly easy to compile locally, so the [`NUR`](https://github.com/nix-community/NUR) might be a better place.

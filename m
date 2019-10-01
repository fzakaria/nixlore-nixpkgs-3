From: "kylewlacy" <kylewlacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] plex-media-player: 2.40.0.1007 -> 2.55.0.1069 + update script
Date: Tue, 01 Oct 2019 07:35:36 +0000
Message-ID: <68938.r295415197@nixpkgs.nixlore.dev>
In-Reply-To: <68938@nixpkgs.nixlore.dev>
References: <68938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68938#pullrequestreview-295415197
X-GitHub-Login: kylewlacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! I tested this out with `nix-build -A plex-media-player` and it builds and runs great

(Also, this is my first time seeing an `updateScript` in a package, so for my own reference, this can be run with `nix-shell maintainers/scripts/update.nix --argstr package plex-media-player` within the nixpkgs repo)

Reviewed-by: kylewlacy <kylewlacy@users.noreply.github.com>

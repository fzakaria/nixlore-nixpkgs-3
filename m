From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] editline: 1.16.1 -> 1.17.0
Date: Mon, 06 Jan 2020 23:22:55 +0000
Message-ID: <77050.c571359500@nixpkgs.nixlore.dev>
In-Reply-To: <77050@nixpkgs.nixlore.dev>
References: <77050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77050#issuecomment-571359500
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW Nix uses `editline`, probably most important in-tree user (only other is `jush`, by same maintainer/author as `editline` so probably okay if looks okay :wink:).

If basic multi-line support is enabled by default, may be good to put through paces by a few folks to ensure `nix repl` is a good experience.  cc @edolstra as unsure who else to ping on that :).

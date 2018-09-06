From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nix 2.1 on 18.09
Date: Thu, 06 Sep 2018 20:08:52 +0000
Message-ID: <46192.c419224640@nixpkgs.nixlore.dev>
In-Reply-To: <46192@nixpkgs.nixlore.dev>
References: <46192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46192#issuecomment-419224640
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #### [40.1.4. Before the final release](https://nixos.org/nixos/manual/#before-the-final-release)
>
> * Release Nix (currently only Eelco Dolstra can do that). [Make sure fallback is updated.](https://github.com/NixOS/nixpkgs/commit/53710c752a85f00658882531bc90a23a3d1287e4)

~~There's the fallback that'll need updating I believe, too.~~ (And as for the release notes, it probably will be mentioned in addition with the minimal version being 2.0, the default being 2.1.1, etc.)

* * *

EDIT: make sure to read the PR before commenting! (Though to be fair the instructions are changing `nixos-rebuild.sh` and not `nix-fallback-paths.nix`.)

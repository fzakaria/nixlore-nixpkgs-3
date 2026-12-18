From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxionary: drop
Date: Fri, 18 Dec 2026 01:26:33 +0000
Message-ID: <603487.r6403195359@nixpkgs.nixlore.dev>
In-Reply-To: <603487@nixpkgs.nixlore.dev>
References: <603487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603487#pullrequestreview-6403195359
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With it being an leaf package and you being the maintainer i am generally fine with dropping it (if someone wants to pick it back up that's their choice), but like stated by @pancaek there should be a throw added to `pkgs/top-level/aliases.nix` like explained here:

https://github.com/NixOS/nixpkgs/tree/master/pkgs#steps-to-remove-a-package-from-nixpkgs

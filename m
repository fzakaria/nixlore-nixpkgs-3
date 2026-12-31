From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support of Cyber Resilience Act
Date: Thu, 31 Dec 2026 11:09:29 +0000
Message-ID: <472828.c8252287990@nixpkgs.nixlore.dev>
In-Reply-To: <472828@nixpkgs.nixlore.dev>
References: <472828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472828#issuecomment-8252287990
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231110929.zPkk-GZ9GB84s59EZD5J1MjIzn0GD5ttg_L4wCGc5io@z>

I feel like all of this is trivial in nixpkgs though? No need to keep derivations. They’re an impl detail and can be reproducibly recomputed from a nixpkgs checkout. A nixpkgs checkout is a complete and accurate record of how you would build a piece of software by construction.

I don’t think you need to keep raw drvs around to have an accurate record. Just your flake.lock files (which are already conveniently in git)

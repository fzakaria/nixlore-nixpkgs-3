From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Wed, 23 Jan 2019 20:09:58 +0000
Message-ID: <53043.c456948306@nixpkgs.nixlore.dev>
In-Reply-To: <53043@nixpkgs.nixlore.dev>
References: <53043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043#issuecomment-456948306
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay in responding here. I haven't read the commit yet but I vaguely recall being poked, at some point, about my opinion replacing the nixos backend with a wg-quick powered backend.

My general feeling about this is that wg-quick is a pile of hacks, and that distributions that already have control over the networking stack can do much better with something custom and focused. I'm happy to help the nix module if there are particular problems with it that need fixing.

Alternatively, if man power is short and you do prefer just relying on the wg-quick stuff, I guess that's fine too, but it probably won't be as slick as the optimal nix-centric integration.

There was some discussion in https://github.com/NixOS/nixpkgs/pull/31250 IIRC.

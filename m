From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-optimise: do not run in container
Date: Tue, 09 Oct 2018 14:31:42 +0000
Message-ID: <48098.c428215584@nixpkgs.nixlore.dev>
In-Reply-To: <48098@nixpkgs.nixlore.dev>
References: <48098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48098#issuecomment-428215584
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My operational practice is to auto-optimize iff the store is on a SSD.  (and no other optimize)

On a rotating drive the savings tend not to be worth the price, regardless of doing the dedup online or offline, and on an SSD the price of auto-optimize seems negligible.

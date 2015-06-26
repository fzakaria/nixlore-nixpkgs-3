From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgs.overridePackages
Date: Fri, 26 Jun 2015 12:37:46 +0000
Message-ID: <8490.c115664449@nixpkgs.nixlore.dev>
In-Reply-To: <8490@nixpkgs.nixlore.dev>
References: <8490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8490#issuecomment-115664449
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, but please document that this shouldn't be used in Nixpkgs itself for efficiency reasons.

It's also kind of bad that we keep adding utility functions to `pkgs` (which, as the name indicates, should be a set of packages) but I don't see an easy solution to that.

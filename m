From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-*: print fetched revision
Date: Sat, 14 Jun 2014 13:56:35 +0000
Message-ID: <2899.c46088554@nixpkgs.nixlore.dev>
In-Reply-To: <2899@nixpkgs.nixlore.dev>
References: <2899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2899#issuecomment-46088554
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that getting the hash of the HEAD is a good idea, but using rev = "HEAD" in package expression is a terrible idea, as this breaks source compilation, and only people having compiled with the right matching source would have a working version.

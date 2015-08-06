From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pysolfc
Date: Thu, 06 Aug 2015 10:42:01 +0000
Message-ID: <9109.c128321636@nixpkgs.nixlore.dev>
In-Reply-To: <9109@nixpkgs.nixlore.dev>
References: <9109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9109#issuecomment-128321636
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

freecell-solver uses libtap and the Perl packages above. They form a dependency tree, but it isn't so smart to create four pull requests for small, auxiliary libraries.

PysolFC? Well, I am building it here, but it is not finished yet. I need some libraries not present in nixpkgs. But freecell-solver is a independent package by itself.

Maybe a change of name would be good.

From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor ~200 package from python-packages.nix -> python-modules
Date: Wed, 17 Oct 2018 13:08:56 +0000
Message-ID: <48471.c430621094@nixpkgs.nixlore.dev>
In-Reply-To: <48471@nixpkgs.nixlore.dev>
References: <48471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48471#issuecomment-430621094
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once upon a time we had a Stratego program for sorting `all-packages.nix`, using the old SDF grammar to get a syntax tree that includes whitespace/comments. https://github.com/NixOS/nixpkgs/blob/7ee6cf21ea5c4a07499ba4e7cb7834653c77af27/maintainers/scripts/sort-attrs.str

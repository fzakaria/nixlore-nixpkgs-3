From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 2.18.28 -> 3.4.5
Date: Tue, 05 Mar 2019 14:01:48 +0000
Message-ID: <56486.c469690249@nixpkgs.nixlore.dev>
In-Reply-To: <56486@nixpkgs.nixlore.dev>
References: <56486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56486#issuecomment-469690249
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

`grass` is fixed on master, so I can re-enable it in QGIS-3, given that it will add approximately 330M to the closure size.

To do that, I just need to rebase, and remove the `wathGrass = false` line from `all-packages.nix`. This can also be done later.

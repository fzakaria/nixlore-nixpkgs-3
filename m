From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.osmnx: 0.8.1 -> 0.9
Date: Fri, 29 Mar 2019 19:25:19 +0000
Message-ID: <57426.c478120986@nixpkgs.nixlore.dev>
In-Reply-To: <57426@nixpkgs.nixlore.dev>
References: <57426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57426#issuecomment-478120986
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure of geopandas on darwin is nothing new, in the [history of that build on hydra](https://hydra.nixos.org/job/nixpkgs/trunk/python37Packages.geopandas.x86_64-darwin), the [last time it tried to build geopandas (all dependencies succeeded)](https://hydra.nixos.org/build/90570209), there was the same error.

The failure of the openblas dependency aarch is also nothing new, has been failing for a while, e.g. https://hydra.nixos.org/build/89676287

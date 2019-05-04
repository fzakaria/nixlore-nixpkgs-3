From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.geopandas: 0.4.1 -> 0.5.0
Date: Sat, 04 May 2019 18:41:29 +0000
Message-ID: <60716.c489353764@nixpkgs.nixlore.dev>
In-Reply-To: <60716@nixpkgs.nixlore.dev>
References: <60716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60716#issuecomment-489353764
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nox-review` works for me, except the py27 path which is already broken by `fiona`'s tests failing. Fixing that in another PR. Non-nixos linux x86_64.

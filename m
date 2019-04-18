From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fetcher improvements
Date: Thu, 18 Apr 2019 23:29:30 +0000
Message-ID: <59858.r228547045@nixpkgs.nixlore.dev>
In-Reply-To: <59858@nixpkgs.nixlore.dev>
References: <59858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59858#pullrequestreview-228547045
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the sources are named "source" on purpose, see:

 - https://github.com/nixos/nixpkgs/commit/c3255fe8ec32
 - https://github.com/NixOS/nix/commit/65b5f177b5fbb1b0778ede047a13a3cee9c59cfe
 - https://github.com/NixOS/nix/issues/904

and I think @domenkozar did a talk on why this was a good change. We should talk a bit on if it is a good idea to go back to the previous way. cc @edolstra

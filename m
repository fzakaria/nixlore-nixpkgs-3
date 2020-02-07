From: "Taneb" <Taneb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.perhaps: jailbreak
Date: Fri, 07 Feb 2020 09:33:28 +0000
Message-ID: <79330.c583308421@nixpkgs.nixlore.dev>
In-Reply-To: <79330@nixpkgs.nixlore.dev>
References: <79330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79330#issuecomment-583308421
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout thanks for the spot, I've got allowBroken = true in my config so I missed that. I've force-pushed changing the YAML, but I'll leave the regeneration to @peti or whoever's merging `haskell-updates`.

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] remove some format hardenings
Date: Tue, 29 May 2018 06:41:39 +0000
Message-ID: <41192.c392668827@nixpkgs.nixlore.dev>
In-Reply-To: <41192@nixpkgs.nixlore.dev>
References: <41192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41192#issuecomment-392668827
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about `haskell.packages.ghc842.ghc`? It also seems to have trouble with the new hardening features: https://hydra.nixos.org/build/75026569. Or is that not related?

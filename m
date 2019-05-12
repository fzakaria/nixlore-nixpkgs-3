From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv, treewide: Better configure platforms
Date: Sun, 12 May 2019 15:09:24 +0000
Message-ID: <60166.c491603893@nixpkgs.nixlore.dev>
In-Reply-To: <60166@nixpkgs.nixlore.dev>
References: <60166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60166#issuecomment-491603893
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer That's not a very helpful comment. What sort of testing is missing in your view? It's targeted at staging, where hydra will (once the PR is merged) rebuild everything including the nixos tests. If that's not good enough for you, please be more specific about what you think we need in addition.

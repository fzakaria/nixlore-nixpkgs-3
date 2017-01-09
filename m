From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 0.10.0 -> 0.12.0rc0
Date: Mon, 09 Jan 2017 15:18:23 +0000
Message-ID: <20794.c271310334@nixpkgs.nixlore.dev>
In-Reply-To: <20794@nixpkgs.nixlore.dev>
References: <20794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20794#issuecomment-271310334
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an aside, I think large, non-trivial packages like TensorFlow should really be separate Nix expressions rather than being in `python-packages.nix`. The use of a mega-expression like `python-packages.nix` prevents (for example) the use of `git log` to see the history of an individual package, and increases the probability of merge conflicts.

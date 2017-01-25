From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: support building with integer-simple
Date: Wed, 25 Jan 2017 09:00:28 +0000
Message-ID: <22121.c275053608@nixpkgs.nixlore.dev>
In-Reply-To: <22121@nixpkgs.nixlore.dev>
References: <22121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22121#issuecomment-275053608
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few questions:

* Should we give names to the compilers build with integer-simple? Advantages are that we can then easily build them on hydra and users can more easily select those compilers without resorting to overriding. Maybe we can use a naming scheme like: `pkgs.haskell.compiler.ghc802.integer-simple` or `pkgs.haskell.compiler.integer-simple.ghc802`.

* Secondly, should we also provide package sets for these compilers?

* Finally, should we build these compilers and/or package sets on hydra or will this increase the load to much?

@peti any ideas?

From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (haskell.packages.ghc802.ghc): (fix llvm dependency)
Date: Fri, 07 Sep 2018 01:35:36 +0000
Message-ID: <33045.c419292725@nixpkgs.nixlore.dev>
In-Reply-To: <33045@nixpkgs.nixlore.dev>
References: <33045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33045#issuecomment-419292725
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jflanglois is there a reason GHC 8 depends on such an old version of LLVM? It's now the only package in nixpkgs that depends on 3.7 and thus the only thing keeping it around. I ask because of https://github.com/NixOS/nixpkgs/issues/30229, because it's quite burdensome to keep maintaining these LLVM packages, especially when they take a billion years to compile each. Can GHC8 be bumped to a newer version of LLVM somehow?

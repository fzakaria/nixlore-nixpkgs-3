From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on ARM platforms
Date: Thu, 11 Jan 2018 20:03:49 +0000
Message-ID: <33353.c357045342@nixpkgs.nixlore.dev>
In-Reply-To: <33353@nixpkgs.nixlore.dev>
References: <33353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33353#issuecomment-357045342
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The question which compiler haskellPackages.ghc should refer to is not
connected to the question of whether or not we'll have binaries from
Hydra. We can configure Hydra to build any package set we like on ARM
CPUs -- it's not limited to "haskellPackages".

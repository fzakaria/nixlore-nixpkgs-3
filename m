From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-autosync: init at 0.2.3
Date: Fri, 15 Jan 2016 10:48:07 +0000
Message-ID: <12367.c171931475@nixpkgs.nixlore.dev>
In-Reply-To: <12367@nixpkgs.nixlore.dev>
References: <12367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12367#issuecomment-171931475
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @FRidh for your explanations. I moved this package to python-packages.nix as you recommended.

If your point of view is also "the nix community" point of view, it would be pertinent to update nix python package documentation to mention the fact that python packages MUST be implemented in python-packages.nix. Currently, the documentation says "Most of Python packages that use buildPythonPackage are defined in pkgs/top-level/python-packages.nix" and the python contributing guidelines doesn't mention the location of python packages.

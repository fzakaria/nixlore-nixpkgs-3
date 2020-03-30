From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.nevergrad: init at 0.3.2
Date: Mon, 30 Mar 2020 07:03:44 +0000
Message-ID: <80424.c605820661@nixpkgs.nixlore.dev>
In-Reply-To: <80424@nixpkgs.nixlore.dev>
References: <80424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80424#issuecomment-605820661
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with `nix-review` but I can't reproduce the problem "manually" in a `nix-shell`.
There is a new release of `nevergrad` (0.4.0) so I tried to package it but it now depends on a pre-built binary package (fcmaes) and I don't know how to package that correctly.
So I'm afraid I have to give up with this package.

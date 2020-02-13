From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bayesian-optimization: init at 1.0.1
Date: Thu, 13 Feb 2020 17:56:54 +0000
Message-ID: <80017.c585889316@nixpkgs.nixlore.dev>
In-Reply-To: <80017@nixpkgs.nixlore.dev>
References: <80017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80017#issuecomment-585889316
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added `pytest` but `nix-build` says "Ran 0 tests" and I don't know why (it seems that the `tests` folder is not present when the test phase is run).

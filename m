From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra: nixos/release-20.03 and unstable fails to evaluate
Date: Wed, 12 Feb 2020 17:54:14 +0000
Message-ID: <79907.c585333445@nixpkgs.nixlore.dev>
In-Reply-To: <79907@nixpkgs.nixlore.dev>
References: <79907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79907#issuecomment-585333445
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thinking from Eelco is the growth of NixOS tests is causing memory pressure problems. Each VM in the tests adds a few hundred MB of RAM consumption for hydra's evaluator.

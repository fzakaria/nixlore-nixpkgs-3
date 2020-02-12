From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra: nixos/release-20.03 and unstable fails to evaluate
Date: Wed, 12 Feb 2020 21:28:49 +0000
Message-ID: <79907.c585426628@nixpkgs.nixlore.dev>
In-Reply-To: <79907@nixpkgs.nixlore.dev>
References: <79907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79907#issuecomment-585426628
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli 447edaa32fcee706be24db4389f4759fad68a785 looks like python (and not a minimal build) was introduced in the stdenv. A minimal python would bring it down from ~270 to ~240.

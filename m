From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: remove unnecessary patch, unbreak
Date: Wed, 22 May 2019 22:36:29 +0000
Message-ID: <61593.c494999573@nixpkgs.nixlore.dev>
In-Reply-To: <61593@nixpkgs.nixlore.dev>
References: <61593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61593#issuecomment-494999573
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I merged your PR's @endgame. Note that you can also use `nix-build -A whatever --arg config '{ allowBroken = true; }'` :)

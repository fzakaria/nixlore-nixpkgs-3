From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.7.0 -> 1.7.1
Date: Thu, 19 Dec 2019 00:48:48 +0000
Message-ID: <75860.c567278438@nixpkgs.nixlore.dev>
In-Reply-To: <75860@nixpkgs.nixlore.dev>
References: <75860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75860#issuecomment-567278438
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pacien (Can we enable automatic testing with NixOS tests for this package?)

This would be something like adding `passthru.tests.nixos-test = nixosTests.matrix-synapse;` along with adding `nixosTests` in the arguments to the package.

I planned to do that someday (as well as for all other nixos tests), but have been under the water for more than a year… :( feel free to submit a PR with changes like that! (that said, for it to actually work, we'll have to wait for https://github.com/NixOS/ofborg/pull/410 to get merged and deployed)

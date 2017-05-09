From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRebar3 and buildMix depend less on hex registry
Date: Tue, 09 May 2017 21:36:20 +0000
Message-ID: <25655.c300308834@nixpkgs.nixlore.dev>
In-Reply-To: <25655@nixpkgs.nixlore.dev>
References: <25655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25655#issuecomment-300308834
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script that updates the registry is [update.sh](https://github.com/erlang-nix/hex-pm-registry-snapshots/blob/master/update.sh). The code that actually creates `hex-packages.nix` is here https://github.com/erlang-nix/hex2nix.

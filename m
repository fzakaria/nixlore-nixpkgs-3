From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.trash: f68ad25a -> 0.9.1
Date: Wed, 11 Jul 2018 15:03:00 +0000
Message-ID: <43361.r136283250@nixpkgs.nixlore.dev>
In-Reply-To: <43361@nixpkgs.nixlore.dev>
References: <43361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43361#pullrequestreview-136283250
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks okay!

One thing I would be interested in is why that ```./trash.diff``` is needed? It seems to disable i686 builds. IIRC we should support that in Nixpkgs (although it doesn't really make sense in Nix).

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>

From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3mux: init at 0.2.0
Date: Mon, 13 Apr 2020 21:32:09 +0000
Message-ID: <85141.c613108457@nixpkgs.nixlore.dev>
In-Reply-To: <85141@nixpkgs.nixlore.dev>
References: <85141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85141#issuecomment-613108457
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @filalex77!

I just tagged 3mux as `v0.1.0` so feel free to update the derivation to use that version. Now that it's tagged, is the `-unstable` suffix still recommended?

I'd also love to be added as a maintainer of this derivation (nixpkgs user `aaronjanse`).

> Why did you name it `_3mux` and not `3mux` like in upstream?

Afaik, a Nix identifier cannot start with a numeral. The package `nixos._1password` does the same thing.

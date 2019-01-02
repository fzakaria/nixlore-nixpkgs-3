From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] way-cooler: 0.8.0 -> 0.8.1
Date: Wed, 02 Jan 2019 18:45:04 +0000
Message-ID: <53220.c450947666@nixpkgs.nixlore.dev>
In-Reply-To: <53220@nixpkgs.nixlore.dev>
References: <53220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53220#issuecomment-450947666
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@P-E-Meunier I've regenerated only way-cooler derivation using recent carnix, components (wc-bg, wc-lock, wc-grab) are left untouched, because I don't know how to merge crates-io.nix files altogether https://nest.pijul.org/pmeunier/carnix/discussions/23 And using an own crates-io.nix file for each component is not good for me.

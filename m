From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optimize Nix build CPU utilization with NIX_MAX_CORES
Date: Wed, 20 Dec 2017 17:48:29 +0000
Message-ID: <31965.c353134281@nixpkgs.nixlore.dev>
In-Reply-To: <31965@nixpkgs.nixlore.dev>
References: <31965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31965#issuecomment-353134281
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `NIX_MAX_CORES` was not meant to be an option of Nix

No, this is not right. The code anticipates that Nix might start providing `NIX_MAX_CORES` and this motivated the choice of the name; but I was not aware of the reason why Nix would do it until https://github.com/NixOS/nixpkgs/pull/31965#issuecomment-346890822.

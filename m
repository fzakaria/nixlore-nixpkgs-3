From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optimize Nix build CPU utilization with NIX_MAX_CORES
Date: Thu, 23 Nov 2017 15:00:31 +0000
Message-ID: <31965.c346640040@nixpkgs.nixlore.dev>
In-Reply-To: <31965@nixpkgs.nixlore.dev>
References: <31965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31965#issuecomment-346640040
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar If you mean that `NIX_BUILD_CORES` by default should equal `NIX_MAX_CORES`, not 1, then I agree, but I'm just keeping the old behaviour, and the default in Nixpkgs does not matter because AFAIK Nix always passes some `NIX_BUILD_CORES` to the builder.

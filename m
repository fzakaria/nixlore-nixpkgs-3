From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages.{elm,elm-test}: 0.19.2 -> 0.19.3
Date: Sat, 19 Dec 2026 19:05:17 +0000
Message-ID: <588358.rc4989485060@nixpkgs.nixlore.dev>
In-Reply-To: <588358.patch.85473385a02e@nixpkgs.nixlore.dev>
References: <588358@nixpkgs.nixlore.dev> <588358.patch.85473385a02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588358#discussion_r4989485060
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-alertmanager/registry.dat b/pkgs/by-name/pr/prometheus-alertmanager/registry.dat

looks like this is just the entire registry.dat, i.e. an exact copy of `pkgs/development/compilers/elm/registry.dat`. I'm planning to fix `elm2nix convert` to produce the small registries in a format compatible with 0.19.3 again, but I don't strongly claim you need to wait for me to do that before going ahead :)

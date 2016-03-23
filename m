From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Mouse: 2.3.0 -> 2.4.5 to fix build issues
Date: Wed, 23 Mar 2016 02:41:12 +0000
Message-ID: <14138.c200140207@nixpkgs.nixlore.dev>
In-Reply-To: <14138@nixpkgs.nixlore.dev>
References: <14138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14138#issuecomment-200140207
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose I can just cherry-pick that change. There's a bit of a flurry to get these fixes into the release branch as quickly as possible, so oversights may occur, no big deal.

Tests can be run really easily via `nix-build`, as in `nix-build nixos/tests/i3wm.nix`. Alternatively, `nix-build nixos/release.nix -A tests.i3wm` should work as well.

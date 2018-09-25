From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: fix fallout from #46193
Date: Tue, 25 Sep 2018 07:30:19 +0000
Message-ID: <47298.c424236689@nixpkgs.nixlore.dev>
In-Reply-To: <47298@nixpkgs.nixlore.dev>
References: <47298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47298#issuecomment-424236689
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it looks like just using `nix-instantiate` on `nixos/release.nixos` only instantiates derivations, but not auto-callable functions. Then again, there are tests in a non-trivial Nix data structure. Is there something like eval-release.nix in Nixpkgs for checking that things evaluate?

From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Thu, 02 Aug 2018 11:27:38 +0000
Message-ID: <44276.c409894926@nixpkgs.nixlore.dev>
In-Reply-To: <44276@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#issuecomment-409894926
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda @FRidh I think this is ready to be merged now.

I also performed a manual test by modifying the graphite test to enable an xserver and install firefox. Then I ran the VM using `$(nix-build nixos/tests/graphite.nix -A driver)/bin/nixos-run-vms` and pointed firefox to graphite-web on localhost:8080. I could successfully operate the app.

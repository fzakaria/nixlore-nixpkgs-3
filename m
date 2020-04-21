From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Euterpea: fix build, unbreak
Date: Tue, 21 Apr 2020 10:08:56 +0000
Message-ID: <85611.c617085356@nixpkgs.nixlore.dev>
In-Reply-To: <85611@nixpkgs.nixlore.dev>
References: <85611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85611#issuecomment-617085356
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made the version constraints more forgiving and fixed the hash (`nix-prefetch-url` is a bad idea with `fetchpatch` appearantly). I briefly checked, but `Jazzkell`, `Kulitta` and `HSoM` don't seem to be marked as broken.

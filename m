From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic: do not propagate builds with `nix-support/propagated-build-inputs`
Date: Sun, 29 Mar 2020 13:30:37 +0000
Message-ID: <83667.c605635936@nixpkgs.nixlore.dev>
In-Reply-To: <83667@nixpkgs.nixlore.dev>
References: <83667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83667#issuecomment-605635936
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @Ericson2314 @matthewbauer for input. Generally speaking, propagating inputs does not mean we want to have them typically written out in `nix-support/propagated-build-inputs`.

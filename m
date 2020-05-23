From: "orivej-nixos" <orivej-nixos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: 1.0.0-errata1 -> 2.0.0
Date: Sat, 23 May 2020 14:03:36 +0000
Message-ID: <88439.c633060000@nixpkgs.nixlore.dev>
In-Reply-To: <88439@nixpkgs.nixlore.dev>
References: <88439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88439#issuecomment-633060000
X-GitHub-Login: orivej-nixos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately staging was broken, I'll temporarily switch to `master`; while building python3.pkgs.cython:
> /nix/store/ri3b04wqx51r3xf2l7z1gz24kr299ks1-python3.7-pkgconfig-1.5.1/nix-support/setup-hook: line 61: export: `NIX\_@wrapperName@\_TARGET\_HOST\_@suffixSalt@=1': not a valid identifier

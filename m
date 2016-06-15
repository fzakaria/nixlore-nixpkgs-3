From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Wed, 15 Jun 2016 23:09:38 +0000
Message-ID: <15043.c226346371@nixpkgs.nixlore.dev>
In-Reply-To: <15043@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#issuecomment-226346371
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always wondered, why is that folder called top-level when it's not the top level? Having all the packages listed in `pkgs/default.nix` would mean less typing for me. And all the `<lang>-packages.nix` could go in `pkgs/development/<lang>-modules/default.nix`. Especially the python one who just references tons of patches from that folder anyways.

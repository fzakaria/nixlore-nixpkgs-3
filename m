From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic: do not propagate builds with `nix-support/propagated-build-inputs`
Date: Sun, 29 Mar 2020 13:49:39 +0000
Message-ID: <83667.c605638789@nixpkgs.nixlore.dev>
In-Reply-To: <83667@nixpkgs.nixlore.dev>
References: <83667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83667#issuecomment-605638789
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, `nix-support` already ends up in `dev`. So it's just a matter of adding `dev` outputs everywhere.

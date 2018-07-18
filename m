From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Feature/ghc gmp
Date: Wed, 18 Jul 2018 08:25:06 +0000
Message-ID: <43711.c405851602@nixpkgs.nixlore.dev>
In-Reply-To: <43711@nixpkgs.nixlore.dev>
References: <43711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43711#issuecomment-405851602
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do `ghcWithPackages` and `ghcWithHoogle` still work properly?

Also, could you please verify that those builds that are supposed to use the gmp-based integer library actually do so? The patch causes re-builds on *all* platforms, not just the interger-simple ones, so I reckon it might be a good idea to make sure there's no regression.

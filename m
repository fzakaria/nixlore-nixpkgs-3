From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hfsevents: fix build
Date: Mon, 18 Jul 2016 15:04:18 +0000
Message-ID: <17046.c233355940@nixpkgs.nixlore.dev>
In-Reply-To: <17046@nixpkgs.nixlore.dev>
References: <17046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17046#issuecomment-233355940
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me like this patch belongs into `cabal2nix`, really, to make sure the package is generated with correct dependencies in the first place.

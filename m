From: "Mx-Angel" <Mx-Angel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: proton-vpn
Date: Sun, 27 Dec 2026 09:10:42 +0000
Message-ID: <607949.c8116623189@nixpkgs.nixlore.dev>
In-Reply-To: <607949@nixpkgs.nixlore.dev>
References: <607949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607949#issuecomment-8116623189
X-GitHub-Login: Mx-Angel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227091042.8h4O-0wmFGpXJGceMbmGDTO8wuZyKJuKWcwAhhIeKvU@z>

This is the same issue mentioned here: https://github.com/NixOS/nixpkgs/issues/607228, a fix has been put in for it, you'll just need to wait for nixpkgs-unstable to be updated. Currently it seems the build for nixpkgs-unstable is having issues (https://status.nixos.org/) so when thats up and running the fixed package should be available and should hopefully be backported.

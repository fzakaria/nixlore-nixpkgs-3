From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: fractal
Date: Wed, 31 Oct 2018 23:18:46 +0000
Message-ID: <47486.c434879981@nixpkgs.nixlore.dev>
In-Reply-To: <47486@nixpkgs.nixlore.dev>
References: <47486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47486#issuecomment-434879981
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dtzWill/nixpkgs/tree/experimental/fractal

Builds on a somewhat messy development branch but just the top ~4 commits are fractal-only and should be usable on something close to master.  You'll need libhandy at perhaps other things, I'm using bits from #45950 (not sure if I'm using latest iteration).

On that, while I'm pinging that PR: libhandy 0.0.4 is out in case that's useful.  Couldn't sort how to get it to find gladeui but hopefully not a problem :).

Also you can "try" fractal if you'd like, store path is "/nix/store/265gxxz6ky8kcwi13xa2c72bvcc1vcdm-fractal-3.30.0-git" and should be available on https://allvm.cachix.org .

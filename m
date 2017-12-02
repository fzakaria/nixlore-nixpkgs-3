From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tex from tetex segfaults
Date: Sat, 02 Dec 2017 21:04:15 +0000
Message-ID: <32264.c348719985@nixpkgs.nixlore.dev>
In-Reply-To: <32264@nixpkgs.nixlore.dev>
References: <32264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32264#issuecomment-348719985
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this, but the `tetex` package may be obsolete. You can use `nix-shell --pure -p texlive.combined.scheme-small --run tex` (and also prebuilt `scheme-basic`, `scheme-medium`, or source-based `scheme-tetex`, or compose your own set of packages).

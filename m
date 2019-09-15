From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: LAPACKE
Date: Sun, 15 Sep 2019 02:35:34 +0000
Message-ID: <68811.c531529142@nixpkgs.nixlore.dev>
In-Reply-To: <68811@nixpkgs.nixlore.dev>
References: <68811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68811#issuecomment-531529142
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have the LAPACK
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/science/math/liblapack/default.nix
The "lapacke" must be some sort of quirk of debian packaging and not a different software.
https://packages.debian.org/sid/liblapacke-dev

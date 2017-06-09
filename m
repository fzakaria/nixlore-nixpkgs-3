From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build python2.7-pycairo
Date: Fri, 09 Jun 2017 09:34:55 +0000
Message-ID: <26475.c307343488@nixpkgs.nixlore.dev>
In-Reply-To: <26475@nixpkgs.nixlore.dev>
References: <26475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26475#issuecomment-307343488
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A python2.pkgs.pycairo --check` builds fine on both master and current `nixpkgs-unstable`.
It might have been possible the host was temporarily down.

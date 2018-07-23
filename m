From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.doctest-discover: Disable tests
Date: Mon, 23 Jul 2018 23:50:23 +0000
Message-ID: <43959.c407235588@nixpkgs.nixlore.dev>
In-Reply-To: <43959@nixpkgs.nixlore.dev>
References: <43959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43959#issuecomment-407235588
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@endgame I did [move the override from `configuration-nix.nix` to `configuration-common.nix`](https://github.com/NixOS/nixpkgs/commit/f30bfcd6235a34768aebd3244cb7c175af39a821) because the former is only for fixing build failures due to Nix. Also see the documentation on the [top of that file](https://github.com/NixOS/nixpkgs/blob/f30bfcd6235a34768aebd3244cb7c175af39a821/pkgs/development/haskell-modules/configuration-nix.nix#L23).

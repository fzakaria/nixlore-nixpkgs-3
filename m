From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package gi-gdkx11 fails to build
Date: Tue, 21 Apr 2020 22:09:00 +0000
Message-ID: <77588.c617439478@nixpkgs.nixlore.dev>
In-Reply-To: <77588@nixpkgs.nixlore.dev>
References: <77588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77588#issuecomment-617439478
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://github.com/NixOS/nixpkgs/blob/release-20.03/pkgs/development/haskell-modules/configuration-hackage2nix.yaml, it does not look like https://github.com/NixOS/nixpkgs/commit/15d71ed75bffc04157416c4d9fa5be24b5a532b7 made it. Also I do not think Haskell infrastructure is supported outside of unstable/master. https://github.com/NixOS/nixpkgs/commits/release-19.09/pkgs/development/haskell-modules/hackage-packages.nix supports that.

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i fails due to "unsupported builtin function 'buildenv'"
Date: Thu, 21 Jun 2018 20:17:14 +0000
Message-ID: <42319.c399229094@nixpkgs.nixlore.dev>
In-Reply-To: <42319@nixpkgs.nixlore.dev>
References: <42319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42319#issuecomment-399229094
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizzup That's not good! Has "haskellPackages.callPackage" been removed? It's still used in a few places.

/cc @peti

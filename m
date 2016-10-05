From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esqueleto does not compile
Date: Wed, 05 Oct 2016 14:45:22 +0000
Message-ID: <19247.c251696020@nixpkgs.nixlore.dev>
In-Reply-To: <19247@nixpkgs.nixlore.dev>
References: <19247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19247#issuecomment-251696020
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in `pkgs/development/haskell-modules/configuration-common.nix`  in nixpkgs there is a place to put patches. You can obtain a patch like this https://github.com/prowdsponsor/esqueleto/compare/2.4.2...enolan:stackage-nightly-updates.patch (first pull request).

if the patch is bigger it is advisable to use `fetchpatch` instead of putting it into `pkgs/development/haskell-modules/patches`.

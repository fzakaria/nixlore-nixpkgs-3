From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.cabal-helper build failed on current master
Date: Sun, 21 Jan 2018 19:04:27 +0000
Message-ID: <32969.c359271712@nixpkgs.nixlore.dev>
In-Reply-To: <32969@nixpkgs.nixlore.dev>
References: <32969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32969#issuecomment-359271712
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wanggang1 have you updated channels? In up to date `nixos-unstable` (which is behind `nixpkgs-unstable`), you should get `cabal-helper-0.8.0.0`, which doesn't have the bug anymore.

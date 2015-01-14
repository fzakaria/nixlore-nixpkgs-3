From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabalJs can't find Cabal_1_22_0_0
Date: Wed, 14 Jan 2015 22:46:16 +0000
Message-ID: <5675.c70008048@nixpkgs.nixlore.dev>
In-Reply-To: <5675@nixpkgs.nixlore.dev>
References: <5675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5675#issuecomment-70008048
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

turns out that `hp.cabalJs` is not the way to build ghcjs things. the way to go is to use `haskellPackages_ghcjs.cabal`

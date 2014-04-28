From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide ghcHEAD which is actually closer to HEAD
Date: Mon, 28 Apr 2014 07:43:31 +0000
Message-ID: <2428.c41531110@nixpkgs.nixlore.dev>
In-Reply-To: <2428@nixpkgs.nixlore.dev>
References: <2428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2428#issuecomment-41531110
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see referenced commit for updated package. I don't know how to test it however because `nix-env -f my/nixpkgs/location -iA haskellPackages_ghcHEAD --dry-run` seems to want to install every Haskell package in the repository with it and in the end fails with `error: cudatoolkit does not support platform i686-linux`. Perhaps someone else can figure out the rest.

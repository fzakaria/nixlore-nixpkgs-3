From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 0.9.0.post1 -> 0.9.3
Date: Tue, 07 Feb 2017 20:17:31 +0000
Message-ID: <22297.c278126953@nixpkgs.nixlore.dev>
In-Reply-To: <22297@nixpkgs.nixlore.dev>
References: <22297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22297#issuecomment-278126953
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh @copumpkin looks like CI is failing unrelated.  can we override and merge?


`$ ./maintainers/scripts/travis-nox-review-pr.sh nixpkgs-verify nixpkgs-manual nixpkgs-tarball nixpkgs-unstable`
`=== Verifying that nixpkgs evaluates...`
`error: value is a string while a list was expected, at /home/travis/build/NixOS/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:93:19`
`The command "./maintainers/scripts/travis-nox-review-pr.sh nixpkgs-verify nixpkgs-manual nixpkgs-tarball nixpkgs-unstable" exited with 1.`

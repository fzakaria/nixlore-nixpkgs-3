From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 0.9.0.post1 -> 0.9.3
Date: Tue, 07 Feb 2017 15:18:56 +0000
Message-ID: <22297.c278030905@nixpkgs.nixlore.dev>
In-Reply-To: <22297@nixpkgs.nixlore.dev>
References: <22297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22297#issuecomment-278030905
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh fixed up passing packages as parameters. tested and working.


UPDATE: unrelated failure in travis ci https://travis-ci.org/NixOS/nixpkgs/jobs/199250310
`3.58s$ ./maintainers/scripts/travis-nox-review-pr.sh nixpkgs-verify nixpkgs-manual nixpkgs-tarball nixpkgs-unstable`
`=== Verifying that nixpkgs evaluates...`
`error: value is a string while a list was expected, at /home/travis/build/NixOS/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:93:19`

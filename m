From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix fails to cross-compile for armv7 due to it using cross-compiled perl during the build
Date: Sun, 28 Jan 2018 00:38:28 +0000
Message-ID: <34273.c361028154@nixpkgs.nixlore.dev>
In-Reply-To: <34273@nixpkgs.nixlore.dev>
References: <34273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34273#issuecomment-361028154
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, see @bgamari's cc6e9996dcffac689f7401475021447c8236546c for nixUnstable anyway.

Needs some touchups for improvements made in cross support since then, but should get things far enough that nix tries to build.

EDIT: might need misc fixups elsewhere in that branch, sorry! :)

From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support High Sierra on Darwin
Date: Wed, 12 Jul 2017 13:03:59 +0000
Message-ID: <27318.c314762532@nixpkgs.nixlore.dev>
In-Reply-To: <27318@nixpkgs.nixlore.dev>
References: <27318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27318#issuecomment-314762532
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Nix repo:

`$ nix-build release.nix -A binaryTarball.x86_64-darwin --arg nixpkgs ./foo`

Where foo is the checkout of this branch.

Then download nixos.org/nix/install and replace the location of the tarball with the result built and hosted somewhere :)

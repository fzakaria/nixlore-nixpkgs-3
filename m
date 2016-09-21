From: "cresh" <cresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Illegal Instruction: 4 on macOS 10.12 Sierra
Date: Wed, 21 Sep 2016 19:22:49 +0000
Message-ID: <17372.c248715619@nixpkgs.nixlore.dev>
In-Reply-To: <17372@nixpkgs.nixlore.dev>
References: <17372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17372#issuecomment-248715619
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin Here is zipped `/nix/store/808dyfyng75li88iw95j3adhk7c9j76l-nix-1.11.2/bin/nix-env` that crashes: [nix-env.zip](https://github.com/NixOS/nixpkgs/files/485849/nix-env.zip).

I'm already working on recovering from the problem: Removing all nix paths from my `$PATH` and downloading and installing nix again gave me a working `nix-env`, now I'm able to reinstall the broken binaries. Is there an easy way to have `nix-env` reinstall everything that is installed?

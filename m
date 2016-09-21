From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mount a separate filesystem for /run/setuid-wrapper-dirs
Date: Wed, 21 Sep 2016 09:03:50 +0000
Message-ID: <18689.c248553454@nixpkgs.nixlore.dev>
In-Reply-To: <18689@nixpkgs.nixlore.dev>
References: <18689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18689#issuecomment-248553454
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`machine# error: anonymous function at /tmp/root/nix/store/5macad415xi66ri7mdhf7661daif4kky-nixos-17.03.git.7ac1780/nixos/pkgs/tools/compression/gzip/default.nix:1:1 called without required argument ‘appleDerivation’, at /tmp/root/nix/store/5macad415xi66ri7mdhf7661daif4kky-nixos-17.03.git.7ac1780/nixos/lib/customisation.nix:56:12`

Something is seriously broken on master.

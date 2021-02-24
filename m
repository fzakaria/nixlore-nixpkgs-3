From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation failure on nixos-graphical-19.09.840.8bf142e001b-x86_64-linux.iso
Date: Wed, 24 Feb 2021 01:21:39 +0000
Message-ID: <71425.c784662087@nixpkgs.nixlore.dev>
In-Reply-To: <71425@nixpkgs.nixlore.dev>
References: <71425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71425#issuecomment-784662087
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this problem when installing 20.09.

The workaround of setting `boot.loader.efi.canTouchEfiVariables = false` worked for me as well.

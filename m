From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages: various changes
Date: Tue, 05 Dec 2017 12:40:09 +0000
Message-ID: <29440.c349292550@nixpkgs.nixlore.dev>
In-Reply-To: <29440@nixpkgs.nixlore.dev>
References: <29440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29440#issuecomment-349292550
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GrahamcOfBorg eval

> undefined variable ‘linuxPackages_hardened_copperhead’ at
> /home/grahamc/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/grahamc-laptop/pkgs/top-level/all-packages.nix:12829:31

Should I add an alias for that? Btw, not all the packages in those
`linuxPackages` evaluate (same as before this patchset).

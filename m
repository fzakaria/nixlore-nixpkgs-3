From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add missing \n in configuration generator for systemd-boot
Date: Sun, 12 Aug 2018 12:52:12 +0000
Message-ID: <44935.c412340883@nixpkgs.nixlore.dev>
In-Reply-To: <44935@nixpkgs.nixlore.dev>
References: <44935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44935#issuecomment-412340883
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thblt If you're curious, I've mostly been hand-editing `nixos/tests/installer.nix` and running it with nix-build :) I'll try your suggestion as well.

Also, could you please amend the commit message to fit [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)? It should be "nixos/systemd-boot: Add missing newline" or something like that. :)

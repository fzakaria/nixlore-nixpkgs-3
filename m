From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Wed, 22 Jun 2022 15:37:25 +0000
Message-ID: <56281.c1163273761@nixpkgs.nixlore.dev>
In-Reply-To: <56281@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#issuecomment-1163273761
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The link above is dead now, it takes you to the nix docs.
Instead use:
- x86_64: https://hydra.nixos.org/job/nix/maintenance-2.9/buildStatic.x86_64-linux/latest/download/1
- aarch64: https://hydra.nixos.org/job/nix/maintenance-2.9/buildStatic.aarch64-linux/latest/download/1

To view all static builds you can start at https://hydra.nixos.org/jobset/nix/maintenance-2.9#tabs-jobs and search for "buildStatic"

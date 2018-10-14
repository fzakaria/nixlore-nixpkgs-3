From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Monero for upcoming hard fork
Date: Sun, 14 Oct 2018 01:23:26 +0000
Message-ID: <48301.c429588566@nixpkgs.nixlore.dev>
In-Reply-To: <48301@nixpkgs.nixlore.dev>
References: <48301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48301#issuecomment-429588566
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[monero-gui didn't previously build on Darwin](https://hydra.nixos.org/job/nixpkgs/trunk/monero-gui.x86_64-darwin) so no regression.

Since the nix log output makes it hard to know for monero:

@GrahamcOfBorg build monero

[monero built on Darwin.](https://hydra.nixos.org/job/nixpkgs/trunk/monero.x86_64-darwin/all?page=1)

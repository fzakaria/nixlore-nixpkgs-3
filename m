From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallels-guest.nix is broken
Date: Tue, 21 Nov 2017 22:26:48 +0000
Message-ID: <31882.c346181827@nixpkgs.nixlore.dev>
In-Reply-To: <31882@nixpkgs.nixlore.dev>
References: <31882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31882#issuecomment-346181827
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://github.com/NixOS/nixpkgs/blob/91d2cf96424cc5209d3cf799bc2b4fa52af34596/pkgs/os-specific/linux/prl-tools/default.nix#L40) value has to be updated with the output of `nix-prefetch-url file://path/to/prl-tools-lin.iso` (and the [version](https://github.com/NixOS/nixpkgs/blob/91d2cf96424cc5209d3cf799bc2b4fa52af34596/pkgs/os-specific/linux/prl-tools/default.nix#L35) should be updated too).

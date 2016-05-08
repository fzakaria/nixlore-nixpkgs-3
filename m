From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ARM SD card image expressions
Date: Sun, 08 May 2016 14:20:31 +0000
Message-ID: <8978.c217722810@nixpkgs.nixlore.dev>
In-Reply-To: <8978@nixpkgs.nixlore.dev>
References: <8978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8978#issuecomment-217722810
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg the latest arm6 image from https://www.cs.helsinki.fi/u/tmtynkky/nixos-arm/installer/ doesn't work for me. Running `curl` causes `Illegal instruction (core dumped)` on a RPI1. This causes `nixos-channel --update` to fail which I think causes `nixos-rebuild` to not find `nixpkgs/nixos` in the nix search path.

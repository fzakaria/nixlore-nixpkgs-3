From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-disk-image: add compressed option to compress qcow2 images
Date: Mon, 13 Nov 2017 14:48:27 +0000
Message-ID: <31535.c343941355@nixpkgs.nixlore.dev>
In-Reply-To: <31535@nixpkgs.nixlore.dev>
References: <31535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31535#issuecomment-343941355
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ~probably what~ broke tests on Hydra.  Try `nix-build nixos/release-combined.nix -A nixos.tests.ec2-nixops --dry-run --show-trace`.

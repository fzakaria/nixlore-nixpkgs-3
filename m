From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Fixes eval and build error of nova image builder
Date: Mon, 26 Oct 2015 12:57:29 +0000
Message-ID: <7876.c151124593@nixpkgs.nixlore.dev>
In-Reply-To: <7876@nixpkgs.nixlore.dev>
References: <7876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7876#issuecomment-151124593
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nova image builder should really be unified with the EC2 image builder in `nixos/maintainers/scripts/ec2/amazon-image.nix` (or at least use `nixos/lib/make-disk-image.nix`).

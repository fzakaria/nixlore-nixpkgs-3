From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.examples.nix: fix documentation example
Date: Mon, 29 Oct 2018 14:20:41 +0000
Message-ID: <49255.c433927875@nixpkgs.nixlore.dev>
In-Reply-To: <49255@nixpkgs.nixlore.dev>
References: <49255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49255#issuecomment-433927875
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhipple what is exactly not working? Because we can query the Nix database (see the test `nixos/tests/docker-tests.nix`).
The purpose of the `buildImageWithNixDB` is to provide a clean Nix store in the container. I'm using it to build Nix builders images.

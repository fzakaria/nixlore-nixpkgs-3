From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Expose nixos-tools (nixos-{generate-config, install, option, rebuild}) into nixpkgs
Date: Tue, 09 Aug 2016 16:37:10 +0000
Message-ID: <17616.c238611908@nixpkgs.nixlore.dev>
In-Reply-To: <17616@nixpkgs.nixlore.dev>
References: <17616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17616#issuecomment-238611908
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: on this as it's already possible to build these tools, e.g. `nix-build nixos/ -A config.system.build.nixos-install`, and they really don't belong in the `pkgs` tree (which is not intended as a place to store source code of packages).

From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix fallout from GCC 7
Date: Thu, 01 Feb 2018 13:39:20 +0000
Message-ID: <31747.c362268350@nixpkgs.nixlore.dev>
In-Reply-To: <31747@nixpkgs.nixlore.dev>
References: <31747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31747#issuecomment-362268350
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Do you know why the `nixos:gcc-7` job on Hydra is configured to evaluate `pkgs/top-level/release.nix` instead of `nixos/release.nix`. I'd like to change that to see if how the nixos tests are doing.

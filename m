From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.stylish-haskell: fix broken dependencies
Date: Sun, 03 May 2020 01:07:49 +0000
Message-ID: <85656.c623037159@nixpkgs.nixlore.dev>
In-Reply-To: <85656@nixpkgs.nixlore.dev>
References: <85656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85656#issuecomment-623037159
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@monadplus If you go to https://status.nixos.org/, you get some links at the top explaining how channels are updated.

Basically, once Hydra builds most of the derivations from the `release-20.03` branch, it updates the `nixos-20.03` channel.  So the `nixos-20.03` channel is normally slightly "lagging behind" the `release-20.03` branch. https://status.nixos.org/ shows you just how far it is lagging behind.

If you wait a few days, you should find `stylish-haskell` on the `nixos-20.03` channel, but if you don't want to wait, there are a few ways to install stuff from other channels/repos.  Please open an issue on here (or somewhere like stackoverflow / NixOS discourse) if you can't figure this out.

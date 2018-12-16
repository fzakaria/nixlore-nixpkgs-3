From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidndk: 17c -> 18b
Date: Sun, 16 Dec 2018 09:00:20 +0000
Message-ID: <50837.c447627281@nixpkgs.nixlore.dev>
In-Reply-To: <50837@nixpkgs.nixlore.dev>
References: <50837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50837#issuecomment-447627281
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This misses a required patch: https://github.com/NixOS/nixpkgs/blob/b26ba90c34e2c01ec8afedb2c2ee608fe0c5f787/pkgs/development/mobile/androidenv/androidndk.nix#L56

broke the nixos [tarball](https://hydra.nixos.org/build/85966960)

I tried to copying the patch from 17c, but that only worked if I removed the 3 last hunks. Not sure if that's correct.

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ISO/OVA closure size reductions
Date: Tue, 25 Sep 2018 11:38:57 +0000
Message-ID: <47296.c424308966@nixpkgs.nixlore.dev>
In-Reply-To: <47296@nixpkgs.nixlore.dev>
References: <47296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47296#issuecomment-424308966
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to Hydra the graphical ISO has exactly the same size and OVA won't evaluate.
```
in job ‘nixos.ova.x86_64-linux’:
attribute 'diskInterface' missing, at /nix/store/5k9kk52bv6zsvsyyvpxhm8xmwyn2yjvx-source/pkgs/build-support/vm/default.nix:316:24
```

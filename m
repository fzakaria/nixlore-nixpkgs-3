From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.btrfs-progs fails to build
Date: Thu, 18 Jun 2020 10:33:43 +0000
Message-ID: <50925.c645932896@nixpkgs.nixlore.dev>
In-Reply-To: <50925@nixpkgs.nixlore.dev>
References: <50925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50925#issuecomment-645932896
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli i can't confirm that building `btrfs-progs` fails at zstd (see attached log)

`nix-build '<nixpkgs>' -A pkgsCross.armv7l-hf-multiplatform.btrfs-progs` [output.log](https://gist.github.com/betaboon/24d958d23cba72c50a852a9bfc0cf4d5)

`<nixpkgs>` points to `nixos-unstable`-channel (at rev: `0a146054bdf6f70f66de4426f84c9358521be31e`)

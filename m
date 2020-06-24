From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.btrfs-progs fails to build
Date: Wed, 24 Jun 2020 12:00:49 +0000
Message-ID: <50925.c648777213@nixpkgs.nixlore.dev>
In-Reply-To: <50925@nixpkgs.nixlore.dev>
References: <50925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50925#issuecomment-648777213
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the same findings, with nixpkgs master at d8d19f249793966d1cce391d54203cc717764e63.

 - `pkgsCross.aarch64-multiplatform.btrfs-progs` succeeds
 - `pkgsCross.armv7l-hf-multiplatform.btrfs-progs` fails

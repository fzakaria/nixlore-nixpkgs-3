From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.btrfs-progs fails to build
Date: Thu, 18 Jun 2020 09:16:15 +0000
Message-ID: <50925.c645892679@nixpkgs.nixlore.dev>
In-Reply-To: <50925@nixpkgs.nixlore.dev>
References: <50925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50925#issuecomment-645892679
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aah, I see - it fails at `zstd` already when trying via `pkgs.pkgsCross.aarch64-multiplatform`, but for ` pkgsCross.armv7l-hf-multiplatform.btrfs-progs`, I can reproduce the build failure from above.

From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: enable UEFI support
Date: Sun, 05 May 2019 12:05:37 +0000
Message-ID: <60984.c489420187@nixpkgs.nixlore.dev>
In-Reply-To: <60984@nixpkgs.nixlore.dev>
References: <60984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60984#issuecomment-489420187
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm noticing that `nixos/tests/boot.nix` actually relies on qemu's embedded iPXE. It might be worth explicitly testing our iPXE build, including the UEFI version.

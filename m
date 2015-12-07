From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails, saying "GRUB_ENABLE_CRYPTODISK=y" is missing in grub
Date: Mon, 07 Dec 2015 17:59:47 +0000
Message-ID: <11521.c162608509@nixpkgs.nixlore.dev>
In-Reply-To: <11521@nixpkgs.nixlore.dev>
References: <11521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11521#issuecomment-162608509
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of https://github.com/NixOS/nixpkgs/issues/11480. Run `mount /boot` to remedy the issue to the extend that `nixos-rebuild boot` can succeed again.

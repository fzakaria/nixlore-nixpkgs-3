From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails, saying "GRUB_ENABLE_CRYPTODISK=y" is missing in grub
Date: Mon, 07 Dec 2015 14:14:47 +0000
Message-ID: <11521.c162534577@nixpkgs.nixlore.dev>
In-Reply-To: <11521@nixpkgs.nixlore.dev>
References: <11521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11521#issuecomment-162534577
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error usually occurs when the device that grub installs to isn't mounted. Please check if `/boot` is mounted. If it is not it might got unmounted due https://github.com/NixOS/nixpkgs/issues/11480. I had this same issue.

From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Wed, 14 Jan 2015 19:54:35 +0000
Message-ID: <4678.c69980096@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-69980096
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, first todo item is implemented in #5772. I thought a separate PR would be best, since I would guess more changes are needed related to that. I presume most references to `config.boot.loader.grub.timeout` will be changed to `config.boot.loader.timeout`. That isn't the case at this time in the PR.

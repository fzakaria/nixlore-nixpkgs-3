From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation over serial via syslinux is unecessarily fiddly
Date: Sun, 24 Mar 2019 08:53:47 +0000
Message-ID: <58198.c475940236@nixpkgs.nixlore.dev>
In-Reply-To: <58198@nixpkgs.nixlore.dev>
References: <58198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58198#issuecomment-475940236
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My reading of the GRUB2 config suggests in GRUB2 the serial terminal isn't enabled by default: https://github.com/NixOS/nixpkgs/blob/2c07a0800a76be01a3c255f39e21877a9a389f84/nixos/modules/installer/cd-dvd/iso-image.nix#L311-L317

What's the rationale for this, and does this apply for syslinux?

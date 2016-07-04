From: "paspanag" <paspanag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub + efi broken
Date: Mon, 04 Jul 2016 17:45:03 +0000
Message-ID: <16374.c230333312@nixpkgs.nixlore.dev>
In-Reply-To: <16374@nixpkgs.nixlore.dev>
References: <16374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16374#issuecomment-230333312
X-GitHub-Login: paspanag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cransom, Thanks!

I used efibootmgr, I'll try to make a fix and do a pull request. Seems to be only one command is needed to do the transition from systemd-boot to grub.

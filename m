From: "noobpurple" <noobpurple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub on nix-17.09 and nix-unstable doesn't respect efiSupport
Date: Thu, 11 Jan 2018 17:45:33 +0000
Message-ID: <33593.c357005765@nixpkgs.nixlore.dev>
In-Reply-To: <33593@nixpkgs.nixlore.dev>
References: <33593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33593#issuecomment-357005765
X-GitHub-Login: noobpurple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, specifying "nodev" allowed it to install properly with the x86_64-efi target. I'm not sure why that worked, though. The option description says that "nodev" just means that the menu is generated but Grub isn't actually installed. Am I missing some documentation somewhere about UEFI and Grub?
Anyway, that solved my issue, so thanks!

From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot failed to install bootloader when install nixos using live CD
Date: Thu, 09 Feb 2017 14:35:56 +0000
Message-ID: <22561.c278658890@nixpkgs.nixlore.dev>
In-Reply-To: <22561@nixpkgs.nixlore.dev>
References: <22561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22561#issuecomment-278658890
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just installed NixOS again and can confirm execute `systemd-machine-id-setup --root=/mnt` before `nixos-install` fixes the issue.

From: "placeybordeaux" <placeybordeaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot live cd
Date: Sun, 15 Nov 2020 19:55:34 +0000
Message-ID: <6265.c727626752@nixpkgs.nixlore.dev>
In-Reply-To: <6265@nixpkgs.nixlore.dev>
References: <6265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-727626752
X-GitHub-Login: placeybordeaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use unetbootin with 20.09. I only had a windows OS booting so I figured it was the best path.

It booted fine via BIOS, it failed to mount /dev/root in UEFI mode.

I needed to both rename the USB drive to `NIXOS_ISO` as well as edit the grub boot label to `NIXOS_ISO` then it booted fine.

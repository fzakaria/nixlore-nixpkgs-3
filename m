From: "Lxtharia" <Lxtharia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating GRUB menu [?] takes far longer on 17.09ish (on EC2) than I remember
Date: Sun, 10 Mar 2024 11:42:55 +0000
Message-ID: <23878.c1987197023@nixpkgs.nixlore.dev>
In-Reply-To: <23878@nixpkgs.nixlore.dev>
References: <23878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23878#issuecomment-1987197023
X-GitHub-Login: Lxtharia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This started happening to me too after setting `boot.loader.grub.useOSProber` to true. It takes 5 minutes to finish and processes show `grub-mount` at 100% cpu usage. It only takes seconds on my Void Linux on the same computer, and detects the same entries as NixOS. NixOS version: 19.03

Did you ever figure out a fix for this? I'm having the same issue on NixOS version 23.11.

os-prober also doesn't add my Arch-entries correctly, so it just puts nixos entries in my grub.cfg and names them "Arch Linux". Probably not related to the grub-mount lag though.

From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard works in BIOS but not anywhere else
Date: Thu, 04 Jun 2020 17:22:43 +0000
Message-ID: <65630.c638993595@nixpkgs.nixlore.dev>
In-Reply-To: <65630@nixpkgs.nixlore.dev>
References: <65630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65630#issuecomment-638993595
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still observing this issue on NixOS 20.03 with kernel 5.4.43.
Disconnecting the touchpad and trackpoint on my Thinkpad seems to allow the keyboard to work.

__nix-info:__
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.43, NixOS, 20.03.2059.05a32d8e771 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(kea): `""`
 - channels(root): `"home-manager-20.03, nixos-20.03.2059.05a32d8e771, nixos-19.09-19.09.2510.2f9bafaca90, nixos-unstable-20.09pre228204.467ce5a9f45"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 crash at end of nixos-rebuild switch --upgrade
Date: Mon, 11 Feb 2019 17:44:15 +0000
Message-ID: <44344.c462423265@nixpkgs.nixlore.dev>
In-Reply-To: <44344@nixpkgs.nixlore.dev>
References: <44344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44344#issuecomment-462423265
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another time where it was **not** reproducible.

stopping the following units: accounts-daemon.service, colord.service, cpufreq.service, modem-manager.service, network-manager.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, udisks2.service
NOT restarting the following changed units: **display-manager.service**, systemd-fsck@dev-disk-by\x2duuid-1455\x2d7FCD.service
activating the configuration...
setting up /etc...
reloading user units for gdm...
reloading user units for davidak...
setting up tmpfiles
reloading the following units: dbus.service
restarting the following units: polkit.service
starting the following units: accounts-daemon.service, colord.service, cpufreq.service, modem-manager.service, network-manager.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, udisks2.service
the following new units were started: systemd-hostnamed.service

---

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.97, NixOS, 18.09.2132.109a28ab954 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2132.109a28ab954, nixos-hardware, nixos-unstable-19.03pre168781.929cc78363e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

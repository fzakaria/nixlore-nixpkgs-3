From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System switching overwrites user-set autorepeat
Date: Wed, 03 Aug 2016 15:18:35 +0000
Message-ID: <9364.c237269415@nixpkgs.nixlore.dev>
In-Reply-To: <9364@nixpkgs.nixlore.dev>
References: <9364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9364#issuecomment-237269415
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just happened again on switch. For reference, these things were restarted/reloaded:

```
removing user ‘avahi’
restarting systemd...
reloading the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, sys-kernel-debug.mount
restarting the following units: polkit.service, sshd.service, systemd-logind.service
starting the following units: alsa-store.service, audit.service, cups.service, kmod-static-nodes.service, network-local-commands.service, network-manager.service, network-setup.service, nix-daemon.service, nscd.service, ntpd.service, rngd.service, rtkit-daemon.service, systemd-journald.service, systemd-modules-load.service, systemd-sysctl.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd.service, systemd-vconsole-setup.service, tlp.service, udisks2.service, upower.service, wpa_supplicant.service
the following new units were started: NetworkManager-dispatcher.service, systemd-hostnamed.service
```

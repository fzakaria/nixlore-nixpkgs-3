From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrade to 18.03 restarted display manager
Date: Sat, 24 Mar 2018 19:19:06 +0000
Message-ID: <37739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37739
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
stopping the following units: ModemManager.service, alsa-store.service, audit.service, bbswitch.service, cpufreq.service, cron.service, docker.service, docker.socket, geoclue.service, kmod-static-nodes.service, localtime.service, network-local-commands.service, network-manager.service, network-setup.service, nix-daemon.service, nix-daemon.socket, nscd.service, ntpd.service, postgresql.service, rngd.service, rtkit-daemon.service, system.slice, systemd-journal-catalog-update.service, systemd-modules-load.service, systemd-sysctl.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-settle.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, tarsnap-guava.timer, udisks2.service, update-locatedb.timer, upower.service, wpa_supplicant.service
Job for system.slice canceled.
NOT restarting the following changed units: display-manager.service, getty@tty1.service, systemd-backlight@backlight:intel_backlight.service, systemd-backlight@leds:dell::kbd_backlight.service, systemd-journal-flush.service, systemd-logind.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-tmpfiles-setup.service, systemd-update-utmp.service, systemd-user-sessions.service, user@499.service
activating the configuration...
setting up /etc...
restarting systemd...
setting up tmpfiles
reloading the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, sys-fs-fuse-connections.mount, sys-kernel-debug.mount
dev-hugepages.mount is not active, cannot reload.
dev-mqueue.mount is not active, cannot reload.
sys-fs-fuse-connections.mount is not active, cannot reload.
sys-kernel-debug.mount is not active, cannot reload.
restarting the following units: polkit.service, systemd-journald.service
starting the following units: ModemManager.service, audit.service, bbswitch.service, cpufreq.service, cron.service, docker.socket, geoclue.service, kmod-static-nodes.service, localtime.service, network-local-commands.service, network-manager.service, network-setup.service, nix-daemon.socket, nscd.service, ntpd.service, postgresql.service, rngd.service, rtkit-daemon.service, systemd-journal-catalog-update.service, systemd-modules-load.service, systemd-sysctl.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-settle.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, tarsnap-guava.timer, udisks2.service, update-locatedb.timer, upower.service, wpa_supplicant.service
the following new units were started: NetworkManager-dispatcher.service, systemd-hostnamed.service, systemd-update-done.service
warning: error(s) occurred while switching to the new configuration
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37739

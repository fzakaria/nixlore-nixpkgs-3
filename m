From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] Gnome 3.36.2
Date: Sun, 03 May 2020 19:23:23 +0000
Message-ID: <86661.r404649368@nixpkgs.nixlore.dev>
In-Reply-To: <86661@nixpkgs.nixlore.dev>
References: <86661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86661#pullrequestreview-404649368
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looking through the logs, I don't see any gnome3 packages causing any regressions:

```
https://github.com/NixOS/nixpkgs/pull/86661
2 package marked as broken and skipped:
linuxPackages_hardkernel_4_14.virtualbox linuxPackages_hardkernel_latest.virtualbox

1 package blacklisted:
tests.nixos-functions.nixosTest-test

25 package failed to build:
almanah deepin.dde-file-manager deepin.deepin-terminal deepin.startdde linuxPackages-libre.virtualbox linuxPackages.virtualbox linuxPackages_4_14.virtualbox linuxPackages_4_19.virtualbox linuxPackages_4_4.virtualbox linuxPackages_4_9.virtualbox linuxPackages_5_5.virtualbox linuxPackages_5_6.virtualbox linuxPackages_hardened.virtualbox linuxPackages_latest-libre.virtualbox linuxPackages_latest_hardened.virtualbox linuxPackages_latest_xen_dom0.virtualbox linuxPackages_latest_xen_dom0_hardened.virtualbox linuxPackages_testing_bcachefs.virtualbox linuxPackages_xen_dom0.virtualbox linuxPackages_xen_dom0_hardened.virtualbox rpm-ostree virtualbox virtualboxHardened virtualboxHeadless virtualboxWithExtpack

145 package built:
adapta-gtk-theme aqemu calls chrome-gnome-shell cloud-init cloud-utils deja-dup discover dropbox-cli elementary-planner empathy evolution-data-server flatpak flatpak-builder folks geany-with-vte gjs gnome-builder gnome-photos gnome-user-docs gnome3.accerciser gnome3.anjuta gnome3.bijiben gnome3.cheese gnome3.dconf-editor gnome3.devhelp gnome3.eog gnome3.evolution gnome3.file-roller gnome3.four-in-a-row gnome3.geary gnome3.gedit gnome3.gnome-applets gnome3.gnome-books gnome3.gnome-boxes gnome3.gnome-calendar gnome3.gnome-characters gnome3.gnome-color-manager gnome3.gnome-contacts gnome3.gnome-control-center gnome3.gnome-disk-utility gnome3.gnome-documents gnome3.gnome-flashback gnome3.gnome-getting-started-docs gnome3.gnome-initial-setup gnome3.gnome-klotski gnome3.gnome-mahjongg gnome3.gnome-maps gnome3.gnome-music gnome3.gnome-panel gnome3.gnome-session gnome3.gnome-settings-daemon gnome3.gnome-shell gnome3.gnome-software gnome3.gnome-sound-recorder gnome3.gnome-taquin gnome3.gnome-terminal gnome3.gnome-tetravex gnome3.gnome-todo gnome3.gnome-tweaks gnome3.gnome-user-share gnome3.gnome-weather gnome3.gpaste gnome3.iagno gnome3.mutter pantheon.mutter gnome3.nautilus gnome3.nautilus-python nemiver orca gnome3.polari gnome3.pomodoro gnome3.quadrapassel simple-scan gnome3.sushi gnome3.totem tracker-miners gnome3.vinagre vte gnomeExtensions.drop-down-terminal gnomeExtensions.gsconnect gtkd gtkpod guake haskellPackages.gi-ostree haskellPackages.gi-vte haskellPackages.termonad libguestfs libguestfs-with-appliance lxterminal malcontent-ui mate.mate-terminal minishift mlterm monitor open-watcom-bin ostree out-of-tree pantheon.appcenter pantheon.elementary-calendar pantheon.elementary-code pantheon.elementary-greeter pantheon.elementary-gsettings-schemas pantheon.elementary-session-settings pantheon.elementary-terminal pantheon.extra-elementary-contracts pantheon.gala pantheon.sideload pantheon.switchboard-plug-pantheon-shell pantheon.switchboard-with-plugs pantheon.wingpanel pantheon.wingpanel-applications-menu pantheon.wingpanel-indicator-bluetooth pantheon.wingpanel-indicator-datetime pantheon.wingpanel-indicator-keyboard pantheon.wingpanel-indicator-network pantheon.wingpanel-indicator-nightlight pantheon.wingpanel-indicator-notifications pantheon.wingpanel-indicator-power pantheon.wingpanel-indicator-session pantheon.wingpanel-indicator-sound pantheon.wingpanel-with-indicators python27Packages.guestfs python37Packages.guestfs python38Packages.guestfs qemu qemu-utils qemu_kvm qemu_test qtemu roxterm sakura stupidterm terminator termite termonad-with-packages tilda tilix vagrant virt-manager virt-viewer xdg-desktop-portal xdg-desktop-portal-gtk xfce.terminal xmonad_log_applet
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

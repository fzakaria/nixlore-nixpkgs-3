From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 5.1.0 -> 5.2.0
Date: Wed, 10 Jul 2019 19:03:29 +0000
Message-ID: <64454.r260296503@nixpkgs.nixlore.dev>
In-Reply-To: <64454@nixpkgs.nixlore.dev>
References: <64454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64454#pullrequestreview-260296503
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After 2 days, my nix-review finally finished. A lot of the failed builds seem to be broken on master and likely to be false regressions.

I don't have enough willpower to determine if they are regressions :).

  Nix-review output
```
[4696 built (20 failed), 3468 copied (2 failed) (23941.7 MiB), 13810.8 MiB DL]
error: build of '/nix/store/mb2dygflywgl6ypydf6rfp77f1vajvxl-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/64454
19 package are marked as broken and were skipped:
chronos gimpPlugins.focusblur gimpPlugins.texturize gnomeExtensions.system-monitor openmodelica python37Packages.cntk uzbl vimprobable2-unwrapped xenPackages.xen_4_5-light xenPackages.xen_4_5-slim xenPackages.xen_4_5-vanilla xfce.xfce4-dict-plugin xfce.xfce4-notes-plugin xfce.xfce4_dict_plugin xfce.xfce4_notes_plugin xfce4-12.xfce4-dict-plugin xfce4-12.xfce4-notes-plugin xfce4-12.xfce4_dict_plugin xfce4-12.xfce4_notes_plugin

67 package failed to build:
Sylk beegfs cntk discover flatpak flatpak-builder gimp-with-plugins gimpPlugins.gimplensfun gimpPlugins.ufraw gnome-builder gnome3.gnome-boxes gnome3.gnome-contacts gnome3.gnome-software shotwell ike kmymoney libguestfs libguestfs-with-appliance libsForQt511.khotkeys libvirt-glib libvmi lutris memtest86-efi minishift python27Packages.baselines python27Packages.cntk python27Packages.dask-jobqueue python27Packages.dask-mpi python27Packages.distributed python27Packages.guestfs python27Packages.neurotools python27Packages.streamz python37Packages.baselines python37Packages.dask-jobqueue python37Packages.dask-mpi python37Packages.dask-xgboost python37Packages.dftfit python37Packages.distributed python37Packages.guestfs python37Packages.lammps-cython python37Packages.streamz qemu_xen qemu_xen-light qemu_xen_4_10 qemu_xen_4_10-light quodlibet quodlibet-full quodlibet-without-gst-plugins quodlibet-xine quodlibet-xine-full qutebrowser rednotebook spark ufraw vagrant virt-viewer virtinst virtmanager xdg-desktop-portal xdg-desktop-portal-gtk xen xen-light xen-slim xen_4_10-light xen_4_10-slim xen_4_10 xfce.xfce4-vala-panel-appmenu-plugin
```

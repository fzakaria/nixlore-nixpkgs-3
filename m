From: "roxma" <roxma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fails to install nixos
Date: Tue, 29 Nov 2016 01:25:53 +0000
Message-ID: <20783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20783
X-GitHub-Login: roxma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this message: `output path ‘/nix/store/4i0sircd91p1wszj7wm2xdf3kz11rlfd-linux-4.8.patch’ has sha256 hash ‘1g1gazxx67kxyw242cli6bf62il7ikzmf0w6v14k44j6b4bihcax’ when ‘0s8apf6l3qm9kln451g4z0pr13f4jdgyval1vfl2abg0dqc5xfhs’ was expected`



```
[root@nixos:/mnt/etc/nixos]# nixos-install 
building the system configuration...
these derivations will be built:
  /nix/store/063v789mlzkv9nbv15xxcabipgj66ygf-vconsole.conf.drv
  /nix/store/08xay0j2d3v373hlnz5j33xjxp2639av-xsession.drv
  /nix/store/0q86np72l609gydhdfg85qijy00dycg4-unit-serial-getty-.service.drv
  /nix/store/0yf9w5dp6i2l1a7kxjispgpny62639vw-unit-dbus.socket.drv
  /nix/store/0z3mynp4riy4m5srscf8if8ibxqph7pp-ntp.conf.drv
  /nix/store/120r6wjgivfj8hbhgfrw2pabvdvkfnf3-unit-ip-up.target.drv
  /nix/store/13kazgym8wmjpnkrjdh2dq537ffwhsps-unit-systemd-random-seed.service.drv
  /nix/store/bq1wbx37i7dz65izligs6admpm9jpfai-pam-environment.drv
  /nix/store/1cfjcylmy8r64x3igi6fmxh2k9fnddm0-passwd.pam.drv
  /nix/store/1ynmxp71ra3ris43lz6mvzblg1sx61c5-ssh-askpass-wrapper.drv
  /nix/store/273l20lslbywp9phc3181z50r8zxrrfa-unit-virtualbox.service.drv
  /nix/store/294agg3b5mkajnq7bq1c1gwh28dmlkhy-unit-remote-fs.target.drv
  /nix/store/2fw78fmabhdv7zxv3ycahdcrslywhchk-i3lock.pam.drv
  /nix/store/2xq8pfqyrn49k51sqm3dr8n2v8vwfhxc-reload-container.drv
  /nix/store/2xs8sm83270qnlrkky6cpgmrpxm33m2k-mesa-drivers+txc-12.0.3.drv
  /nix/store/ndicaqnp3n981lklhsvcq8k2970n1nnw-linux-4.8.patch.drv
  /nix/store/2znikx6bd84m3p6vm77sp6ywzxfxkqm1-broadcom-sta-6.30.223.271-4.4.28.drv
  /nix/store/3a8i37bgjq7h17qcahdd5hmbcl5sgssv-unit-alsa-store.service.drv
  /nix/store/ia43afiphqnd18rbsxfg9gyfsrkc6lzi-mdadm.conf.drv
  /nix/store/q0x1ip6m2bjpiih2gk23361lsv4k5bvw-kernel-modules.drv
  /nix/store/naw4l5n2k9ry9wm9f348r398vxz5crp6-kernel-modules-shrunk.drv
  /nix/store/vk4bsk53733l4fn8pdmwc66z1iwdnay4-stage-1-init.sh.drv
  /nix/store/cmby07yn23hgy6aifrf6ddb8lrmhn53m-initrd.drv
  /nix/store/cwgky8xymvfy5clllj2nzzdrwcs0a49d-opengl-drivers-32bit.drv
  /nix/store/48s63dlprh5m1j50gg61cn36ilqmz1k4-kde.pam.drv
  /nix/store/4nzw11rz54bd5j2g2p4dg7zawvravmv6-groupdel.pam.drv
  /nix/store/4pbvhdhlvrnvfm51j85i0anqalbd3x6s-groupmod.pam.drv
  /nix/store/3sp6lfx9jz1gwkr1a5vpmg2kg7znz6d9-unit-local-fs.target.drv
  /nix/store/3sxak1g4x4k8rw4bqnsaq7wmij8dj19m-unit-save-hwclock.service.drv
  /nix/store/3yqdk8mk32kbyyg326brwpfnjhwsa2qc-unit-systemd-user-sessions.service.drv
  /nix/store/42zcg5abq66xwi8lpamcacb15n554jiq-unit-systemd-journal-gatewayd.socket.drv
  /nix/store/440pv1r994dqikr7mh8dzx4xw984ld9q-unit-fs.target.drv
  /nix/store/6mpfchjwfb50p3yp2qkk12lnl710h2dw-unit-keys.target.drv
  /nix/store/77nc3k790r8d7virnxmkfwrxbz7qxf0z-unit-console-getty.service-disabled.drv
  /nix/store/ckq08cdkaaxwd6x3jrmk9w0lc55i8fla-unit-script.drv
  /nix/store/7akgyrgvh4n5c58mj4ad77r9f0h09z4z-unit-nixos-upgrade.service.drv
  /nix/store/8h8ib7fcwqwifvgf52ldz5k9hq3dxw2v-unit-nix-daemon.service.drv
  /nix/store/94paa4a0gn34n1sv2pkqm3vzx36pxzq3-unit-script.drv
  /nix/store/8rr078jbyr2m89ma25f4ng5l27g8wvr5-unit-ntpd.service.drv
  /nix/store/8w0vrip64x7d3m065xkj2z1zwav9m4j0-unit-systemd-sysctl.service.drv
  /nix/store/9apm8k812sgmgd8ycychxnca1xslpwjd-xserver.conf.drv
  /nix/store/bvw4wr3p2lh7ljyx61j1ik86pd82wcig-desktops.drv
  /nix/store/8csd0c2y4lmx339yabwc03bl38116ws0-kdmrc.drv
  /nix/store/mg5jq3gpdm6fliqsrwkivc3lna62z2xb-unit-script.drv
  /nix/store/yc7rbinx2bm6w0w63chkhlbbiq6igp5f-unit-script.drv
  /nix/store/95qwcwfj83cp76aiq717myyxsig1cnrn-unit-display-manager.service.drv
  /nix/store/9ipah7zcis9sjjdynyxz2r2i48wf1rza-unit-systemd-vconsole-setup.service.drv
  /nix/store/9lp2sdnjz0zwxpcb3m119w34k18rxf0a-unit-udisks2.service.drv
  /nix/store/a7xjikkrl0qabpqnxsl2xs9yiwvdfsa8-unit-mdmon-.service.drv
  /nix/store/a1h6c96sgqmk14jd4swdkh4kd8ggsrza-unit-script.drv
  /nix/store/afw3ar06nmnicwpak5i7cfymw6dc2pba-unit-network-local-commands.service.drv
  /nix/store/kbd0adn2zanp39n44hkanlg645s5jx9y-unit-script.drv
  /nix/store/ar86rsvrb40yr9fbrz1v3xnibqs9sjvc-unit-network-manager.service.drv
  /nix/store/b8vamhx3nvwj18pjly2jwyffnc1rkyiq-unit-mdadm-shutdown.service.drv
  /nix/store/cbvy23wh89rkl0kfwnpwv4xbyd21vv6j-unit-cpufreq.service.drv
  /nix/store/jhydhkgdkjmqyyr90wbwgi5209vym395-unit-script.drv
  /nix/store/cdnp4zamv659hv9cd4babvvi7nk97zp9-unit-cron.service.drv
  /nix/store/fs1rsd2bbsx2b01l08dfqkb1p62hfizi-unit-script.drv
  /nix/store/clfmwhrxy9kn99w33iff4c5w6ml02mvp-unit-nix-gc.service.drv
  /nix/store/cyhmj1cz88cjndrvxpynsdcw8dsj9lsq-unit-systemd-udevd.service.drv
  /nix/store/gk7fwxb0qjv67md83f7wynfd67d8jzin-unit-systemd-journal-flush.service.drv
  /nix/store/8mm14sgmc19lcaw24gsns61l2h4wr4ji-sshd_config.drv
  /nix/store/pvsym9w20ckbcwdwa1svjwxz6fc6jb5f-unit-script.drv
  /nix/store/hjpmqplc69r39h81h3ssrp4h4h6b8yg2-unit-sshd.service.drv
  /nix/store/4rdms3r5j5389y0chsbxm0ig786gpzq4-unit-script.drv
  /nix/store/5zb2g50bgahlf1526ijinw6fpj2vpx2z-unit-script.drv
  /nix/store/7dcf0hgp7myyy6pqr4f34jyb9wdd14kn-unit-script.drv
  /nix/store/cfz02ah4arbh3fshj8gvff4qfwh8i44z-unit-script.drv
  /nix/store/hkr5q3xicb8gdxpc3f2c3acdn5vb87n7-unit-container-.service.drv
  /nix/store/hl9zj0anw7q0mkjw5d5qg351r53fdjij-unit-rngd.service.drv
  /nix/store/hn5wkvjpfga6h8awj7c5axm1rqrsdzq7-unit-network-online.target.drv
  /nix/store/ihyd98l37ksimv29l3iq2p8zrb0mz61c-unit-mdadm-grow-continue-.service.drv
  /nix/store/m713q7hn01x5nxbwab60adngab5k2cs5-nixos.conf.drv
  /nix/store/j51swyrvsc7ywyawldk9qfaggb500nfl-unit-systemd-modules-load.service.drv
  /nix/store/jb9mw56zqj27jfhkjmcmykswp82wgrn7-unit-systemd-update-utmp.service.drv
  /nix/store/k9i7p55p7pcf40a6bd8d6xkxy61s1r21-unit-nix-daemon.socket.drv
  /nix/store/56ay8b7g3cdfwwd2cilrmmfni17ix2n2-unit-script.drv
  /nix/store/qnhwc4sqmj1jz0i3pv2a4kf7wbbrkdcq-nscd.conf.drv
  /nix/store/x9sy2sl08pkjidaabr2ikkd4zf4jkv1w-unit-script.drv
  /nix/store/k9vikfbkjy3zka1dxqsyjgb9cadsq0d3-unit-nscd.service.drv
  /nix/store/mm3a0hprhzjz40ahlkx8cz5vkgdj617b-unit-systemd-binfmt.service.drv
  /nix/store/mcdwpj0l0i3fdiymdjvkvbhylffz73sz-unit-script.drv
  /nix/store/nkjcvc8xml0fsmfb9bb2vqmqap6kq7mp-unit-update-locatedb.service.drv
  /nix/store/zvx406cfccacwd3ijnn0cazvkr4mzc8f-nixos-help.drv
  /nix/store/viivn54fcg48yw70anhr9fwc8s709ks8-system-path.drv
  /nix/store/vf7wqfr1zrxlzprx5qvs9s13ih4rwxac-dbus-conf.drv
  /nix/store/nl7yf1wwgavls9yx93sq3y5ll6d971ld-unit-dbus.service.drv
  /nix/store/nq58fm33vrmdr83avdbfwn84lffg8q2s-unit-systemd-remount-fs.service.drv
  /nix/store/p0hwc611vpvzga4xbhrvc1rwqzbp6jxz-unit-network-pre.target.drv
  /nix/store/fnas3n7q8rf79cw1s2ak0rapx45zwq5l-unit-script.drv
  /nix/store/pcnw2sdw3zz5hfqakj43bal35p5ks98v-unit-post-resume.service.drv
  /nix/store/px7kqvlnjnbhnncxf2p22ivai9zsq5na-unit-container-getty-.service.drv
  /nix/store/pxnsq8nkw6blnr4v2x8pp37sb9zb5v03-unit-network-interfaces.target.drv
  /nix/store/q3rfzg88x9hsc9jb3hkq9a4xc4bqdhfm-unit-getty-.service.drv
  /nix/store/r4bjarbmnq64pw3md9gnyz8nhdldr2fb-unit-remote-fs-pre.target.drv
  /nix/store/kns1ajk2x0hy0mnm6n88idzamv96s21v-unit-script.drv
  /nix/store/s5wvrj0xa67yq0qlx331n24s7ds5klg7-unit-network-setup.service.drv
  /nix/store/sn5h3lyfr13vyjg8hzg4c81xsjmanf43-unit-systemd-journald.service.drv
  /nix/store/vfgkxn56vkjdjfwbpcl8j7p1bmg4c6l6-unit-post-resume.target.drv
  /nix/store/whmqcmd4pzd58zfpmlm3ra6xahxnmyq9-unit-audit.service.drv
  /nix/store/wkbyfhsmk8gi210hskfsp6qicvivhdan-unit-upower.service.drv
  /nix/store/wzilfdymw1g38vichv18kvg6alml4mmw-unit-user-.service.drv
  /nix/store/x2rzgg2bb1qh2372qb7sqfnv1mg0jkgb-unit-systemd-backlight-.service.drv
  /nix/store/x6zh8dvaih3hdjiaxmb2cclr50rhdb1s-unit-polkit.service.drv
  /nix/store/d51gl1cqii4qs86j53mgq0rwvim2fazf-unit-script.drv
  /nix/store/xmp087wqra7x2xcayl65cljf4jc83p9w-unit-prepare-kexec.service.drv
  /nix/store/xqs9111rvl6n6vs7cv4m69i0rzc4mv55-unit-firewall.service.drv
  /nix/store/y0kvwd0mq6hjzsynwr41vgg1rkrs0j4z-unit-systemd-logind.service.drv
  /nix/store/znm7vvzkcziljcrxmbfv8n4c4a6rd9ms-unit-systemd-rfkill-.service.drv
  /nix/store/3is2cbv46isz6bb5ry9k74dd8sz5bg81-unit-script.drv
  /nix/store/zygi8j6ams2173i6l70cfrlvbps96j39-unit-pre-sleep.service.drv
  /nix/store/59xvj2zfgj9khsh40rn5p17rq5v6zkfr-system-units.drv
  /nix/store/5b9bwikv11j1w1nyqfmqpihw4xh5arlh-sshd.pam.drv
  /nix/store/5ba9mpivij3fbrvlpq0jpxms3zs8cv27-sudo.pam.drv
  /nix/store/5v2sp6gb62l7v83b6j0fcrcqxal7sl9c-smb-dummy.conf.drv
  /nix/store/622ayvz9ykpml664dlapzwsgc04a233w-login.defs.drv
  /nix/store/6qsa9hq8as8lliy6wm8ipsxb1pa1psbd-polkit-1.pam.drv
  /nix/store/6x14dhfz4z3ci6lk7wj4cwr0fnxsa1lv-usermod.pam.drv
  /nix/store/73kw3x2f7qmlcl2h0xq3rr066cxxxsff-runuser-l.pam.drv
  /nix/store/95q3bhxic94sl6f7y6z885q9lh59jqw7-vlock.pam.drv
  /nix/store/9c4ljjpfxlsz7l3jpdvls0v6his3pjlh-ftp.pam.drv
  /nix/store/d73hgyndql2va2cjy7hbg8papz73gq1d-login.pam.drv
  /nix/store/d789d4hzd606yl06p5ws7nry76lqvfaj-useradd.pam.drv
  /nix/store/djiknixpf1wil69sv615qkbz2jm0k00d-cups.pam.drv
  /nix/store/fmjz73pq5ls3wy2x345f8zvvnh615nyv-xlock.pam.drv
  /nix/store/gyg3mpipd68sj3404i0zyqvqpmbhc1i6-chpasswd.pam.drv
  /nix/store/j7p6zd77ryrbm0ba18gazqp3q0kz215s-groupadd.pam.drv
  /nix/store/ks9apdxa3d59wc7q29f4nraf2x24a4gn-set-environment.drv
  /nix/store/lahnzxqmad0v33qn584v6bkny2in4q5d-etc-profile.drv
  /nix/store/laid2gfvph45fxx3cjrqg1p8sc50dch3-other.pam.drv
  /nix/store/mapkgnaw7vmki7vggjk8wnnk80hfxfzl-chsh.pam.drv
  /nix/store/p3hihq3fc5m940c7saja8ggj2afd2dd8-screen.pam.drv
  /nix/store/pgkl2wamhvfp4p9wn2shgipbyx6pdl42-udev-rules.drv
  /nix/store/q4gihnphgphgayd50kqjhgl1lak9dvfz-xscreensaver.pam.drv
  /nix/store/rwf1k1x9pw4k379n5c7lrq12sc1nssvf-su.pam.drv
  /nix/store/s45bqv2kf5v5ir2ygiypflhk32z65wjk-chfn.pam.drv
  /nix/store/8y4hwkc4rja6rmdahibkd0csr5zljka2-nameservers.drv
  /nix/store/s5smsvji4lmxc15sxjyviywlsi2pzr2m-02overridedns.drv
  /nix/store/sg4rl99ahc8jcm2dfj30ny7f82b6f5jl-useradd.drv
  /nix/store/v0acah9abg3xlnyl7p9v1pb9zpsnfb67-groupmems.pam.drv
  /nix/store/3i395ka7hm7a6k0ip03wq6dyc26im26m-unit-ssh-agent.service.drv
  /nix/store/9vcyjddkly2iji59nq2nb4lk1kv1spzc-unit-dbus.service.drv
  /nix/store/vcy41h0f12l0576nawlksxplc089rd7j-user-units.drv
  /nix/store/vx34hlcb2dgl0yksg4v84lksf71l5inl-systemd-user.pam.drv
  /nix/store/w02d9c2dr8fya542b1m1nbny10wxaxyh-i3lock-color.pam.drv
  /nix/store/yaxl0xdw42nk6r68wig3lc22pd552ikl-runuser.pam.drv
  /nix/store/zrix4wnpmg3kzcrfr8f5cmia23i37n4n-userdel.pam.drv
  /nix/store/frahrxnrzp07nimvy3crf0wai9lamrps-etc.drv
  /nix/store/3hg0d89incih7gndrwsxx4v81x3cymk9-nixos-system-nixos-16.09.1013.cb83dae.drv
building path(s) ‘/nix/store/dcqj9fnxy04gi4wy45188dxnkaiy56pg-login.defs’
building path(s) ‘/nix/store/4i0sircd91p1wszj7wm2xdf3kz11rlfd-linux-4.8.patch’

trying https://aur.archlinux.org/cgit/aur.git/plain/004-linux48.patch?h=broadcom-wl-dkms
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1835  100  1835    0     0    141      0  0:00:13  0:00:13 --:--:--   399
output path ‘/nix/store/4i0sircd91p1wszj7wm2xdf3kz11rlfd-linux-4.8.patch’ has sha256 hash ‘1g1gazxx67kxyw242cli6bf62il7ikzmf0w6v14k44j6b4bihcax’ when ‘0s8apf6l3qm9kln451g4z0pr13f4jdgyval1vfl2abg0dqc5xfhs’ was expected
cannot build derivation ‘/nix/store/2znikx6bd84m3p6vm77sp6ywzxfxkqm1-broadcom-sta-6.30.223.271-4.4.28.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/pcn4rkn3s3p8wnb0sqf8mkrncv399g7l-mdadm.conf’
cannot build derivation ‘/nix/store/q0x1ip6m2bjpiih2gk23361lsv4k5bvw-kernel-modules.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/3hg0d89incih7gndrwsxx4v81x3cymk9-nixos-system-nixos-16.09.1013.cb83dae.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/3hg0d89incih7gndrwsxx4v81x3cymk9-nixos-system-nixos-16.09.1013.cb83dae.drv’ fail
```

configurations.nix
```nix
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  nixpkgs.config.allowUnfree = true;

  # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Shanghai";

  services.openssh.enable = true;
  services.cron.enable = true;

  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.autorun =  true;
  services.xserver.layout = "us";
  services.xserver.xkbOptions = "eurosign:e";

  # Enable the KDE Desktop Environment.
  services.xserver.displayManager.kdm.enable = true;
  services.xserver.desktopManager.kde5.enable = true;

  services.xserver.videoDrivers = [ "nvidia"  "ati_unfree" ];
  services.xserver.synaptics.enable = true;
  services.xserver.synaptics.twoFingerScroll = true;

  hardware.opengl.driSupport32Bit = true;

  # Select internationalisation properties.
  i18n = {
    consoleFont = "Lat2-Terminus16";
    consoleKeyMap = "us";
    defaultLocale = "en_US.UTF-8";
  };

  # The NixOS release to be compatible with for stateful data such as databases.
  system.stateVersion = "16.09";

}
```

hardware-configuration.nix

```nix
# Do not modify this file!  It was generated by ‘nixos-generate-config’
# and may be overwritten by future invocations.  Please make changes
# to /etc/nixos/configuration.nix instead.
{ config, lib, pkgs, ... }:

{
  imports = [ ];

  boot.initrd.availableKernelModules = [ "ata_piix" "xhci_pci" "usb_storage" "sd_mod" "sr_mod" ];
  boot.initrd.kernelModules = [ "wl" ];
  boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];

  boot.loader.grub.device = "/dev/disk/by-id/usb-SanDisk_Ultra_Fit_4C530001031024108240-0:0"; # or "nodev" for efi only

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/52657a59-b796-4b8d-bce6-b84f2e5d5fa2";
      fsType = "ext4";
    };

  swapDevices = [ ];

  nix.maxJobs = lib.mkDefault 1;
  virtualisation.virtualbox.guest.enable = true;
}

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20783

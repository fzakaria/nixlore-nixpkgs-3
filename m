From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 crash at end of nixos-rebuild switch --upgrade
Date: Tue, 07 Aug 2018 13:19:21 +0000
Message-ID: <44344.c411052695@nixpkgs.nixlore.dev>
In-Reply-To: <44344@nixpkgs.nixlore.dev>
References: <44344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44344#issuecomment-411052695
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another rebuild without problems including

```
  /nix/store/55zwn8g6nqnip8f6dyk4x729ncrpjfxv-system-path.drv
  /nix/store/s522zmfp1vzlk5l77ymmgrxb7flxlf7v-xsession.drv
  /nix/store/0iqp3m5xgbdz5yiaxqmnpha5hr8llrj1-desktops.drv
  /nix/store/109g1na7grsv4l2q4xm4vvdwynzwcc6y-unit-display-manager.service.drv
  /nix/store/4bpdg06vgs4225srjlsf0dbs9xcr1rbi-unit-systemd-fsck-.service.drv
  /nix/store/519mlybi9ib1v18nm0wzxwinbdq7c1cm-unit-cpufreq.service.drv
  /nix/store/vlgs7kncl7i1bd5fg8wq4jswvirzcxih-kernel-modules-shrunk.drv
  /nix/store/fvy7ii0lbnnba6m6wdj434bh4vy942xh-stage-1-init.sh.drv
  /nix/store/54f602ck0rmd866n5a8c0j3scj5dp8jj-initrd.drv
  /nix/store/5lqfh53aw5zrz5h1fy5218hpq9sjg5vl-etc-nixos.conf.drv
  /nix/store/p21l5xmv2qc506qan1flp4swkkncdn51-dbus-1.drv
  /nix/store/kkrplxn5qn95rbsjzjb05i4k4xwgpigs-unit-dbus.service.drv
  /nix/store/wkkjxcwdyawmkacgj3ls6wmm81iyh0cs-unit-polkit.service.drv
  /nix/store/g03samj2zx47b1301d4p6h0mg4hk0nqb-system-units.drv
  /nix/store/pxqd2kfmpf908xv6lp5b7yr61l4yd55p-user-units.drv
  /nix/store/wd19pl6ry5qrhxg887rxl5a97ni7199y-issue.drv
  /nix/store/x1x3f355bq00wn9krfzja65hzswg4y19-etc-os-release.drv
  /nix/store/bj6mvip6m7x29id3rlsx8nzc2kr78ysx-etc.drv
  /nix/store/cqsnpz4zm5zl6qqvhbsg6pi0l4f3nrf8-nixos-system-ethmoid-18.03.133034.230f98aa79b.drv
these paths will be fetched (63.58 MiB download, 121.62 MiB unpacked):
  /nix/store/6x1s9qn07n9xiivwbxw72kgskam8wdq8-linux-4.14.60
  /nix/store/adnl12g8z38rximlhf7w6hw9w2fx359n-virtualbox-modules-5.2.14-4.14.60
  /nix/store/l79bchg8i8wi85m3gkpaq0g7ys6wndr4-firmware
  /nix/store/p74487jwds0kadagljiyhnz73wab6i57-cpupower-4.14.60
  /nix/store/q89dy4n1z9hjc4pilx3gsvjrni33i2d3-nixos-version
  /nix/store/qxli28dnhvw1drb4pri5zjymzzp126jj-python3-3.5.6
  /nix/store/r7f47mmh4l6hq9i640143cswksfjk79i-kernel-modules
```

So this might be fixed somehow.

I close it now and observe the next updates.

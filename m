From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.livelossplot: init at v0.5.0
Date: Fri, 28 Feb 2020 18:21:42 +0000
Message-ID: <77281.r366593868@nixpkgs.nixlore.dev>
In-Reply-To: <77281@nixpkgs.nixlore.dev>
References: <77281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77281#pullrequestreview-366593868
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
commit LGTM

not sure what is up with "broken" noise
```
https://github.com/NixOS/nixpkgs/pull/77281
56 package marked as broken and skipped:
digitalbitbox gdata-sharp linuxPackages-libre.sch_cake linuxPackages.sch_cake linuxPackages_4_14.sch_cake linuxPackages_4_4.evdi linuxPackages_5_5.sch_cake linuxPackages_hardened.sch_cake linuxPackages_hardkernel_4_14.bpftrace linuxPackages_hardkernel_4_14.can-isotp linuxPackages_hardkernel_4_14.chipsec linuxPackages_hardkernel_4_14.digimend linuxPackages_hardkernel_4_14.evdi linuxPackages_hardkernel_4_14.mba6x_bl linuxPackages_hardkernel_4_14.prl-tools linuxPackages_hardkernel_4_14.sch_cake linuxPackages_latest-libre.sch_cake linuxPackages_latest_hardened.sch_cake linuxPackages_latest_xen_dom0.sch_cake linuxPackages_latest_xen_dom0_hardened.sch_cake linuxPackages_testing_bcachefs.sch_cake linuxPackages_xen_dom0_hardened.sch_cake muslCross octave-jit php72Packages-unit.php_excel php72Packages-unit.v8 php72Packages-unit.v8js php72Packages.php_excel php72Packages.v8 php72Packages.v8js php73Packages-unit.php_excel php73Packages-unit.v8 php73Packages.php_excel php73Packages.v8 php74Packages-unit.couchbase php74Packages-unit.pcs php74Packages-unit.php_excel php74Packages-unit.v8 php74Packages.pcs php74Packages.php_excel php74Packages.v8 python27Packages.caffe python27Packages.flitBuildHook python27Packages.habanero python27Packages.handout python27Packages.hass-nabucasa python27Packages.livereload python37Packages.nixpart python37Packages.notify python37Packages.pyblock python38Packages.libselinux python38Packages.nixpart python38Packages.poezio python38Packages.pyblock torchPackages.lua-cjson torchPackages.luaffifb

3 package built:
python27Packages.livelossplot python37Packages.livelossplot python38Packages.livelossplot
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

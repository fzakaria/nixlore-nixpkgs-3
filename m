From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.rope: disable for Python>=3.8
Date: Mon, 23 Mar 2020 05:49:54 +0000
Message-ID: <83009.r379146777@nixpkgs.nixlore.dev>
In-Reply-To: <83009@nixpkgs.nixlore.dev>
References: <83009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83009#pullrequestreview-379146777
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise LGTM

```
1 package removed:
python3.8-rope (†0.8.1)

https://github.com/NixOS/nixpkgs/pull/83009
29 package marked as broken and skipped:
clang-sierraHack-stdenv crossLibcStdenv linuxPackages-libre.sch_cake linuxPackages.sch_cake linuxPackages_4_14.sch_cake linuxPackages_4_19.sch_cake linuxPackages_4_4.sysdig linuxPackages_4_9.sysdig linuxPackages_hardened.sch_cake linuxPackages_hardkernel_4_14.r8168 linuxPackages_hardkernel_4_14.rtlwifi_new linuxPackages_hardkernel_4_14.sch_cake linuxPackages_hardkernel_4_14.sysdig linuxPackages_latest-libre.sch_cake linuxPackages_latest_hardened.sch_cake linuxPackages_latest_xen_dom0.sch_cake linuxPackages_latest_xen_dom0_hardened.sch_cake linuxPackages_testing_hardened.sch_cake linuxPackages_xen_dom0.sch_cake ocamlPackages.stog python38Packages.nixpkgs-pytools python38Packages.pyls-isort python38Packages.pyls-mypy python38Packages.python-language-server python38Packages.spyder python38Packages.spyder_3 synfigstudio telepathy-salut telepathy_salut
```

package broken on master

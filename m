From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.vhba: 20190302 -> 20190410
Date: Wed, 15 May 2019 12:38:01 +0000
Message-ID: <60819.r237791765@nixpkgs.nixlore.dev>
In-Reply-To: <60819@nixpkgs.nixlore.dev>
References: <60819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60819#pullrequestreview-237791765
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 60819` [1](https://github.com/Mic92/nix-review)

  3 package failed to build:
- linuxPackages-libre.vhba (linuxPackages_latest_xen_dom0_hardened.vhba ,linuxPackages_xen_dom0_hardened.vhba)
  - linuxPackages_latest-libre.vhba (linuxPackages_latest_xen_dom0_hardened.vhba ,linuxPackages_xen_dom0_hardened.vhba)
  - linuxPackages_testing_hardened.vhba (linuxPackages_latest_xen_dom0_hardened.vhba ,linuxPackages_xen_dom0_hardened.vhba)

  10 package were build:
- linuxPackages.vhba (linuxPackages_latest_xen_dom0_hardened.vhba ,linuxPackages_xen_dom0_hardened.vhba)
  - linuxPackages_4_14.vhba (linuxPackages_latest_xen_dom0_hardened.vhba ,linuxPackages_xen_dom0_hardened.vhba)
  - linuxPackages_4_4.vhba (linuxPackages_latest_xen_dom0_hardened.vhba ,linuxPackages_xen_dom0_hardened.vhba)
  - linuxPackages_4_9.vhba (linuxPackages_latest_xen_dom0_hardened.vhba ,linuxPackages_xen_dom0_hardened.vhba)
  - linuxPackages_5_0.vhba (linuxPackages_latest_xen_dom0_hardened.vhba ,linuxPackages_xen_dom0_hardened.vhba)
  - linuxPackages_hardened.vhba (linuxPackages_latest_xen_dom0_hardened.vhba ,linuxPackages_xen_dom0_hardened.vhba)
  - linuxPackages_latest_hardened.vhba (linuxPackages_latest_xen_dom0_hardened.vhba ,linuxPackages_xen_dom0_hardened.vhba)
  - linuxPackages_latest_xen_dom0.vhba (linuxPackages_latest_xen_dom0_hardened.vhba ,linuxPackages_xen_dom0_hardened.vhba)
  - linuxPackages_testing_bcachefs.vhba (linuxPackages_latest_xen_dom0_hardened.vhba ,linuxPackages_xen_dom0_hardened.vhba)
  - linuxPackages_xen_dom0.vhba (linuxPackages_latest_xen_dom0_hardened.vhba ,linuxPackages_xen_dom0_hardened.vhba)

---
Failing three were already failing on Hydra

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>

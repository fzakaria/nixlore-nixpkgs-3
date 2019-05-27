From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8821au: update for Linux 5.0
Date: Mon, 27 May 2019 21:07:10 +0000
Message-ID: <60072.r242389775@nixpkgs.nixlore.dev>
In-Reply-To: <60072@nixpkgs.nixlore.dev>
References: <60072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60072#pullrequestreview-242389775
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

From nix-review:
```
6 package failed to build:
linuxPackages-libre.rtl8821au linuxPackages_5_1.rtl8821au linuxPackages_latest-libre.rtl8821au linuxPackages_latest_hardened.rtl8821au linuxPackages_latest_xen_dom0.rtl8821au linuxPackages_testing_hardened.rtl8821au

8 package were build:
linuxPackages.rtl8821au linuxPackages_4_14.rtl8821au linuxPackages_4_4.rtl8821au linuxPackages_4_9.rtl8821au linuxPackages_5_0.rtl8821au linuxPackages_hardened.rtl8821au linuxPackages_testing_bcachefs.rtl8821au linuxPackages_xen_dom0.rtl8821au
```
`linuxPackages_5_1.rtl8821au` is currently broken on Hydra: https://hydra.nixos.org/job/nixpkgs/trunk/linuxPackages_5_1.rtl8821au.x86_64-linux

Reviewed-by: veprbl <veprbl@users.noreply.github.com>

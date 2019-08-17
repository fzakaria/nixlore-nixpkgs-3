From: "warrenc5" <warrenc5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant: nl80211: Failed to open /proc/sys/net/ipv4/conf/p2p-dev-wlp4s0/drop_unicast_in_l2_multicast: No such file or directory
Date: Sat, 17 Aug 2019 14:30:45 +0000
Message-ID: <40089.c522242191@nixpkgs.nixlore.dev>
In-Reply-To: <40089@nixpkgs.nixlore.dev>
References: <40089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40089#issuecomment-522242191
X-GitHub-Login: warrenc5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having similar issue - custom tuxonice kernel 4.16.0+- old debian system.

https://github.com/albfan/miraclecast/issues/345

I actually do have this file for all my other interfaces, but not the p2p interface that ?just got created.

> ~>vdir /proc/sys/net/ipv4/conf/wlp3s0/drop_unicast_in_l2_multicast

`-rw-r--r-- 1 root root 0 Aug 17 08:00 /proc/sys/net/ipv4/conf/wlp3s0/drop_unicast_in_l2_multicast`

The patch did happen.. will investigate further

https://patchwork.kernel.org/patch/7559041/

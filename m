From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8814au: init at 4.3.21
Date: Sat, 24 Feb 2018 14:04:45 +0000
Message-ID: <35470.c368230531@nixpkgs.nixlore.dev>
In-Reply-To: <35470@nixpkgs.nixlore.dev>
References: <35470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35470#issuecomment-368230531
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build linuxPackages_testing_bcachefs.rtl8814au -p linuxPackages.rtl8814au -p linuxPackages_4_15.rtl8814au -p linuxPackages_4_9.rtl8814au -p linuxPackages_
4_4.rtl8814au -p linuxPackages_copperhead_hardened.rtl8814au -p linuxPackages_xen_dom0_hardened.rtl8814au -p linuxPackages_xen_dom0.rtl8814au -p linuxPackages_latest_hardened.rtl8814au -p linuxPackages_latest_xen
_dom0.rtl8814au -p linuxPackages_latest_xen_dom0_hardened.rtl8814au -p linuxPackages_samus_4_12.rtl8814au -p linuxPackages_hardened.rtl8814au

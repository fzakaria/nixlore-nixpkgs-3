From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.3.7 -> 1.4.0
Date: Sun, 25 Aug 2019 12:35:54 +0000
Message-ID: <67414.c524626711@nixpkgs.nixlore.dev>
In-Reply-To: <67414@nixpkgs.nixlore.dev>
References: <67414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67414#issuecomment-524626711
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
cannot build derivation '/nix/store/gj7z5b6dd73s5qsfm5i5knmfdf8db11s-chipsec-1.4.0.drv': 1 dependencies couldn't be built
builder for '/nix/store/jbvqzqvd22isirck7wsy441wxhfry263-linux-4.19.67-libre-src.drv' failed with exit code 1; last 10 log lines:
  drivers/net/wireless/broadcom/b43legacy/main.c: removed blobs

  BRCMSMAC - Broadcom IEEE802.11n PCIe SoftMAC WLAN driver
  drivers/net/wireless/broadcom/brcm80211/brcmsmac/mac80211_if.c: disabled non-Free firmware-loading machinery
  drivers/net/wireless/broadcom/brcm80211/brcmsmac/mac80211_if.c: removed blobs

  BRCMFMAC - Broadcom IEEE802.11n embedded FullMAC WLAN driver
  drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c: disabled non-Free firmware-loading machinery
  ERROR: drivers/net/wireless/broadcom/brcm80211/brcmfmac/common.c did not change, something is wrong
  Use --force to ignore
cannot build derivation '/nix/store/cmwn7ihflqlhz2hdzs1zf5f08pzbi2ig-linux-config-4.19.67.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sfmx1w2di30cdzj3pz01n3w9gsl33xnl-linux-4.19.67.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zy5za3611bl2hbaxka1zgyhway96525x-chipsec-1.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fsvlf7s3nmdm2yl7i7dkljzzxgkas6pl-env.drv': 2 dependencies couldn't be built
[15 built (2 failed), 34 copied (2291.4 MiB), 1068.7 MiB DL]
error: build of '/nix/store/fsvlf7s3nmdm2yl7i7dkljzzxgkas6pl-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67414
2 package are marked as broken and were skipped:
linuxPackages_hardkernel_4_14.chipsec linuxPackages_hardkernel_latest.chipsec

2 package failed to build:
linuxPackages-libre.chipsec linuxPackages_latest-libre.chipsec
```

@GrahamcOfBorg build linuxPackages_latest-libre.chipsec

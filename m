From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_hardened_copperhead: 4.14.11a -> 4.14.12a
Date: Sat, 06 Jan 2018 17:33:28 +0000
Message-ID: <33485.r87080397@nixpkgs.nixlore.dev>
In-Reply-To: <33485@nixpkgs.nixlore.dev>
References: <33485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33485#pullrequestreview-87080397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
  CC [M]  drivers/net/wireless/realtek/rtlwifi/rc.o
  CC [M]  drivers/scsi/libfc/fc_lport.o
  CC [M]  drivers/net/wireless/realtek/rtlwifi/regd.o
  CC [M]  drivers/scsi/libfc/fc_rport.o
  CC [M]  drivers/net/wireless/realtek/rtlwifi/stats.o
  CC [M]  drivers/net/wireless/realtek/rtlwifi/pci.o
  CC [M]  drivers/scsi/libfc/fc_fcp.o
  CC [M]  drivers/net/wireless/realtek/rtlwifi/usb.o
building of ‘/nix/store/av3ah3knpbibiwpq7ry6m7wgrvsix46f-linux-4.14.12-a.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/av3ah3knpbibiwpq7ry6m7wgrvsix46f-linux-4.14.12-a.drv’ failed
```

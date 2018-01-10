From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [17.09] Linux 4.14.13, 4.4.111, 4.9.76
Date: Wed, 10 Jan 2018 14:40:58 +0000
Message-ID: <33697.r87855855@nixpkgs.nixlore.dev>
In-Reply-To: <33697@nixpkgs.nixlore.dev>
References: <33697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33697#pullrequestreview-87855855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
  CC [M]  drivers/staging/lustre/lustre/llite/vvp_io.o
  CC [M]  drivers/scsi/am53c974.o
  CC [M]  drivers/scsi/megaraid.o
  CC [M]  drivers/staging/lustre/lustre/llite/vvp_object.o
  CC [M]  drivers/net/wireless/realtek/rtlwifi/rtl8192ee/led.o
  CC [M]  drivers/net/wireless/realtek/rtlwifi/rtl8192ee/phy.o
  CC [M]  drivers/staging/lustre/lustre/llite/vvp_req.o
  CC [M]  drivers/scsi/atp870u.o
building of ‘/nix/store/7vxd0vdk0wgkgyvaxlwirbahw36xnjw2-linux-4.9.76.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/7vxd0vdk0wgkgyvaxlwirbahw36xnjw2-linux-4.9.76.drv’, ‘/nix/store/jw29r755inba6n6f6mdk2jwn3440kx1w-linux-4.14.13.drv’, ‘/nix/store/pkld7796hws4hs4by4z96kdmvj4b5bpv-linux-4.4.111.drv’ failed
```

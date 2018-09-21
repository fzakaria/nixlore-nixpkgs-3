From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: Build everywhere, since MinGW works, for 18.09
Date: Fri, 21 Sep 2018 18:41:14 +0000
Message-ID: <47144.c423634250@nixpkgs.nixlore.dev>
In-Reply-To: <47144@nixpkgs.nixlore.dev>
References: <47144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47144#issuecomment-423634250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47144&attempt_id=8def98c6-4e40-4f2f-bd2c-ee25bd409c97)

Attempted: libusb1

Partial log (click to expand)
```
these paths will be fetched (0.39 MiB download, 1.59 MiB unpacked):
  /nix/store/gaf83n7ig64i72fr8kxl8lcaw5ij4j2p-libusb-1.0.22
  /nix/store/x4pbhf21ps4lazmbjjaldx4vip9jbkfs-systemd-239-lib
copying path '/nix/store/x4pbhf21ps4lazmbjjaldx4vip9jbkfs-systemd-239-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/gaf83n7ig64i72fr8kxl8lcaw5ij4j2p-libusb-1.0.22' from 'https://cache.nixos.org'...
/nix/store/gaf83n7ig64i72fr8kxl8lcaw5ij4j2p-libusb-1.0.22
```

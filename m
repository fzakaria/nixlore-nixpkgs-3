From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.libusb1: Fix darwin build
Date: Sun, 09 Sep 2018 19:43:34 +0000
Message-ID: <46440.c419739853@nixpkgs.nixlore.dev>
In-Reply-To: <46440@nixpkgs.nixlore.dev>
References: <46440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46440#issuecomment-419739853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46440&attempt_id=57182755-61df-4628-9147-edf823608dcc)

Attempted: python27Packages.libusb1, python36Packages.libusb1

Partial log (click to expand)
```
these paths will be fetched (0.11 MiB download, 0.58 MiB unpacked):
  /nix/store/4yx8nrzd1ajvcyaakfpfpwzppg9ip2fy-python2.7-libusb1-1.6.6
  /nix/store/rgd1b46lvfcirr65qzd7m36z0y33vww8-python3.6-libusb1-1.6.6
copying path '/nix/store/4yx8nrzd1ajvcyaakfpfpwzppg9ip2fy-python2.7-libusb1-1.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/rgd1b46lvfcirr65qzd7m36z0y33vww8-python3.6-libusb1-1.6.6' from 'https://cache.nixos.org'...
/nix/store/4yx8nrzd1ajvcyaakfpfpwzppg9ip2fy-python2.7-libusb1-1.6.6
/nix/store/rgd1b46lvfcirr65qzd7m36z0y33vww8-python3.6-libusb1-1.6.6
```

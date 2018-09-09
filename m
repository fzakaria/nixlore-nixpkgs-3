From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.libusb1: Fix darwin build
Date: Sun, 09 Sep 2018 20:13:08 +0000
Message-ID: <46440.c419741742@nixpkgs.nixlore.dev>
In-Reply-To: <46440@nixpkgs.nixlore.dev>
References: <46440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46440#issuecomment-419741742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46440&attempt_id=a4799f77-dbe3-47bf-bff1-5f3ee18ccb3d)

Attempted: python27Packages.libusb1, python36Packages.libusb1

Partial log (click to expand)
```
============================= test session starts ==============================
platform darwin -- Python 2.7.15, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /private/tmp/nix-build-python2.7-libusb1-1.6.6.drv-0/libusb1-1.6.6, inifile:
collected 14 items / 1 deselected

usb1/testUSB1.py .............                                           [100%]

=================== 13 passed, 1 deselected in 0.13 seconds ====================
/nix/store/5y5mhdccdg2vyxqi97kgjqkkbbafh7wa-python2.7-libusb1-1.6.6
/nix/store/57azfzcmii8pjs2m5gnwl8kag0kshfk0-python3.6-libusb1-1.6.6
```

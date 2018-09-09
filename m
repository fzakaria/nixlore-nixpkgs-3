From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.libusb1: Fix darwin build
Date: Sun, 09 Sep 2018 20:13:31 +0000
Message-ID: <46440.c419741762@nixpkgs.nixlore.dev>
In-Reply-To: <46440@nixpkgs.nixlore.dev>
References: <46440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46440#issuecomment-419741762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46440&attempt_id=852f77d3-f81c-495d-a16a-63c1a426b005)

Attempted: python27Packages.libusb1, python36Packages.libusb1

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/libusb1-1.6.6, inifile:
collected 14 items / 1 deselected

usb1/testUSB1.py .s...........                                           [100%]

============== 12 passed, 1 skipped, 1 deselected in 0.26 seconds ==============
/nix/store/f0xgy2pfx2ksim5yfvbzyl4194z8331b-python2.7-libusb1-1.6.6
/nix/store/6b170xr457giqfkgzipcgwa2s0s6ai8k-python3.6-libusb1-1.6.6
```

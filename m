From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.libusb1: Fix darwin build
Date: Sun, 09 Sep 2018 20:13:20 +0000
Message-ID: <46440.c419741752@nixpkgs.nixlore.dev>
In-Reply-To: <46440@nixpkgs.nixlore.dev>
References: <46440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46440#issuecomment-419741752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46440&attempt_id=baee015f-70ff-477d-bde9-81688905656f)

Attempted: python27Packages.libusb1, python36Packages.libusb1

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/libusb1-1.6.6, inifile:
collected 14 items / 1 deselected

usb1/testUSB1.py .s...........                                           [100%]

============== 12 passed, 1 skipped, 1 deselected in 0.35 seconds ==============
/nix/store/m092j5cpvhfai41rknpf0471qfsg0ani-python2.7-libusb1-1.6.6
/nix/store/cqa2qd0wpkx93br5kvrfh80jxmxi4ha9-python3.6-libusb1-1.6.6
```

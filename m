From: "michas2" <michas2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing NixOS on EFI based Intel NUC using USB stick does not output to VGA console
Date: Wed, 31 Oct 2018 11:09:14 +0000
Message-ID: <49511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49511
X-GitHub-Login: michas2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to install NixOS on an Intel NUC using a USB stick.
I get the rEFInd boot manager, but running any of the option does only produce a black screen. (The boot process seems to continue but without any visible output it is pretty much impossibe to do anything useful with it.)

(Ubuntu installs fine, so it seems to to be a hardware only issue.)

### Steps to reproduce

* Download a [current nixos iso](https://d3g5gsiof5omrk.cloudfront.net/nixos/18.09/nixos-18.09.1023.06fb0253afa/nixos-minimal-18.09.1023.06fb0253afa-x86_64-linux.iso) and use `dd` to write it to some USB stick.
* Boot from that device
* Notice the rEFInd boot manager to appear, presenting some nixos entries
* Choose any of the options
* Admire the flawless black screen. :)

## Technical details

What kind of details could I collect in order to debug this further?
(Unfortunately the device does not have an serial console.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49511

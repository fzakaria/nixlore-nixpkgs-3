From: "juh2" <juh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ova fails to rebuild the default configuration
Date: Tue, 04 Oct 2016 14:08:30 +0000
Message-ID: <19223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19223
X-GitHub-Login: juh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The OVA fails to rebuild the default configuration
### Steps to reproduce

Install the fresh ova NixOS 16.09.663.3dc0897 (x86_64-linux)

Import the ova to VirtualBox

Start NixOS

type: nixos-rebuild test

Error see attached screenshot.
## Technical details

https://d3g5gsiof5omrk.cloudfront.net/nixos/16.09/nixos-16.09.671.c89c1ba/nixos-16.09.671.c89c1ba-x86_64-linux.ova

![virtualbox_nixos 16 09 663 3dc0897 x86_64-linux _04_10_2016_15_56_01](https://cloud.githubusercontent.com/assets/1416069/19077389/bde71bda-8a4c-11e6-8512-de1de6598815.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19223

From: "Myrl" <Myrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gma500_gfx
Date: Fri, 15 Apr 2016 16:10:18 +0000
Message-ID: <14727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14727
X-GitHub-Login: Myrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

gma500_gfx is not working, without any output to dmesg.

I "confirmed" that gma500_gfx is the concerned module since this is the module used in both Arch Linux and Lubuntu. A thing to note is that this already runs _before_ X is started.
### Steps to reproduce

Boot up nixos according to technical details
## Technical details

Sorry for not following the format, I've accidentally overwritten my system, and neither am I concerned if this will really get fixed.

Fresh install of nixos through a 16.03 LiveCD.
Notebook is a Toshiba NB520 with an Atom processor with Intel GMA 3650.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14727

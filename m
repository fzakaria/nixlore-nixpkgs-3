From: "elaOnMars" <elaOnMars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to boot NixOS on MacBook, 2009, 64-bit
Date: Thu, 26 Apr 2018 13:26:19 +0000
Message-ID: <39550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39550
X-GitHub-Login: elaOnMars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Booting of NixOS on a MacBook of 2009 (64-bit) is not possible.
I've tested several nix configurations.
Previously I have tried it with rEFInd. Then I have purged 
all traits of MacOSX to have a clean HDD for NixOS.

The installation on an AMD hardware with the same
ISO was successfully!

Issue https://github.com/NixOS/nixpkgs/issues/38477 could be related.

### Steps to reproduce
I've tested several nix configurations
as described thoroughly here:
https://gist.github.com/elaOnMars/7b1fbb6b3576ca82fb18e364081ef94d


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39550

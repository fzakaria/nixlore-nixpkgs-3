From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redshift temperature.day and night are swapped
Date: Mon, 25 Feb 2019 05:55:34 +0000
Message-ID: <56333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56333
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The options for redshift temperature day and night are switched. 

### Steps to reproduce

Include `services.redshift.temperature.day` and `services.redshift.temperature.night` in your configuration. This persists with using `services.redshift.latitude` and `services.redshift.longitude` so this should not be in any way relating to #45994 as this happens when the location is specified manually.

## Technical details

* System: NixOS 18.09.1853.c2950341d03 (Jellyfish)
* Nix version: nix-env 2.1.3
* Nixpkgs version: 18.09.1853.c2950341d03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56333

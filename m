From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fleet: broken and unmaintained upstream, should be removed
Date: Mon, 16 Apr 2018 13:16:54 +0000
Message-ID: <39007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39007
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`fleet` is [deprecated and no longer maintained upstream](https://github.com/coreos/fleet).
The version currently in `nixpkgs` builds but does not seem to run.

I suggest we remove `fleet` and the corresponding nixos module rather than trying to fix it.

/cc maintainers @cstrahan @jgeerds @offlinehacker

### Steps to reproduce

`nix-build '<nixpkgs/nixos/tests/fleet.nix>' ` and observe errors when trying to start `fleetd`.

## Technical details

nixos `18.03.132008.ad771371fb2`, same on current master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39007

From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unifi module doesn't open port 6789
Date: Thu, 07 Feb 2019 05:54:42 +0000
Message-ID: <55377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55377
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos/modules/services/networking/unifi.nix` opens most of the ports required for the Unifi controller, except it's missing port 6789, which is used for the UniFi mobile speed test.

/cc @erictapen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55377

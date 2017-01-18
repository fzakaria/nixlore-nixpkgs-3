From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why is there both an `intel-gpu-tools` and an `xorg.intelgputools`?
Date: Wed, 18 Jan 2017 17:18:46 +0000
Message-ID: <21976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21976
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Both of these exist in master:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/x11/xorg/default.nix#L605
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/intel-gpu-tools/default.nix

Is there a reason for it? As far as I can tell they seem to be the same software.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21976

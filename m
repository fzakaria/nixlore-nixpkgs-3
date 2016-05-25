From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disable nvidia-cg-toolkit by default
Date: Wed, 25 May 2016 20:07:34 +0000
Message-ID: <15707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15707
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Right now retroarch isn't being built by Hydra because it depends on nvidia-cg-toolkit. According to the [README](https://github.com/libretro/RetroArch/blob/0a613c04a6758ac4ba5ead79f5ad651ec5f816af/README.md) it is an optional dependency. Let's add an option to enable/disable it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15707

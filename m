From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Binary cache for interpreted languages packages
Date: Fri, 31 Aug 2018 07:52:24 +0000
Message-ID: <45849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45849
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In d008513af25f264accdbd4f496bfe13803e28190 building of language specific packages was disabled on hydra. Now that faster hardware is available (https://grahamc.com/blog/an-epyc-nixos-build-farm) can they be re-enabled, or is it not worth it because they don't take very long to build locally? Even so, wouldn't that point be moot? If they don't take a long time to build locally they shouldn't take a long time to build on Hydra either.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45849

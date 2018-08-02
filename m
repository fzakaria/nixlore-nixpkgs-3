From: "ninjarai4" <ninjarai4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: SVP
Date: Thu, 02 Aug 2018 03:22:23 +0000
Message-ID: <44333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44333
X-GitHub-Login: ninjarai4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SVP is an application that performs motion interpolation on videos so that you can watch them at a higher framerate.
https://www.svp-team.com/wiki/Main_Page
https://www.svp-team.com/wiki/SVP:Linux

If we are going to add this package there are some caveats. The file served from https://www.svp-team.com/wiki/Download changes every time there is an update and old versions are not hosted anywhere on the site (except for a few very old versions).
The maintainer for the AUR package solves this by hosting old versions on github. We might want to point to that download instead of the one hosted on SVP's site.
https://aur.archlinux.org/packages/svp/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44333

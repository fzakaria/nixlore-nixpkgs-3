From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv unpacking: Preserve timestamps when copying files breaks zipfiles
Date: Fri, 29 Jan 2016 08:29:11 +0000
Message-ID: <12663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12663
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eelco reverted a fix for <1980 dates issue in zip files. See https://github.com/NixOS/nixpkgs/commit/f4553d721972e6a437c9f367af2bb0967b773998

Example package: pythonPackages.gyp

Possible fix: https://github.com/triton/triton/commit/52f9121ffbe37f405d9f41a9d5dc4ae884fc652a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12663

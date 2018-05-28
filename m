From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake.x86_64-darwin broken, now requires ApplicationServices
Date: Mon, 28 May 2018 00:34:31 +0000
Message-ID: <41161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41161
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After  https://gitlab.kitware.com/cmake/cmake/commit/5de37a4a6474fa569e2ac28d5e9c164b6e7d2f46, CMake needs to be built with ApplicationServices. At one time we did this but it was decided to avoid putting a proprietary dependency in such a core package. Should we file an issue with CMake?

https://hydra.nixos.org/build/74954644/nixlog/1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41161

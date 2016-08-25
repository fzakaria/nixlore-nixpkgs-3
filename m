From: "lukasoyen" <lukasoyen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable Intel Vulkan driver for mesa 12.0.1
Date: Thu, 25 Aug 2016 17:14:27 +0000
Message-ID: <17993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17993
X-GitHub-Login: lukasoyen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the update to mesa 12.0.1 in #17495 it would now be possible to enable the intel vulkan driver with the `--with-vulkan-drivers=intel` configure flag. It might be good to do this before the mesa update transitions from `staging` to `master`.

(I tried it and failed as a nix noob. :/)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17993

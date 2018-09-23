From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Merge profiles/graphical.nix & installer/cd-dvd/installation-cd-graphical-base.nix
Date: Sun, 23 Sep 2018 23:43:04 +0000
Message-ID: <47256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47256
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
These two files are really similar and can hopefully be refactored to reuse the same code. installation-cd-graphical-base.nix was added in #46510 by @worldofpeace. hopefully i understand its use case and we can make it more generic to apply in the virtualbox appliances.

See discussion in https://github.com/NixOS/nixpkgs/pull/47204

> So I think there is some confusion here because ```profiles/graphical.nix``` & ```installer/cd-dvd/installation-cd-graphical-base.nix``` do almost the exact same thing. The main difference is one is going into the .iso and the other into the .ova. It seems like we should refactor to avoid duplication here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47256

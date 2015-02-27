From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Speed up `nix-env -i`
Date: Fri, 27 Feb 2015 22:33:23 +0000
Message-ID: <6594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6594
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently when you run

`nix-env -i chromium`

it waits for a long time. What about try `nixos.pkgs.chromium` as hotcheck, and if that fails, do the full search?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6594

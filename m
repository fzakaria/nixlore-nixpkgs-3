From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config: respect discard, noatime for filesystems
Date: Sun, 24 Dec 2017 02:44:23 +0000
Message-ID: <33028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33028
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, even if BTRFS volume is mounted with discard, `nixos-generate-config` will emit hardware config without that option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33028

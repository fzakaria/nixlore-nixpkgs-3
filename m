From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firewall: add support for TCP/UDP port ranges
Date: Wed, 19 Feb 2014 16:01:19 +0000
Message-ID: <1789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1789
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support for port ranges to `firewall.nix`, which is a surprising omission that I encountered. This is particularly useful for packages like `mosh`, which use a wide UDP port range by default for incoming connections (60000 to 61000), and without it makes such a package much more annoying to support.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1789
base-commit: 21d1e7deb1ac64bbb49a6b0e6d777b6a6e6975e6

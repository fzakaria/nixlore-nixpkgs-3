From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] network-interfaces: Add support for creating vlans
Date: Mon, 30 Dec 2013 03:54:55 +0000
Message-ID: <1431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1431
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds support for vlan creation at machine startup, so that we
can adjust interface settings for vlan devices using nix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1431
base-commit: 0270be1eb65879cbe2d5a35c43b272ad34ac7715

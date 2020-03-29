From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] network-interfaces: fix literalExample arguments
Date: Sun, 29 Mar 2020 00:03:36 +0000
Message-ID: <83633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83633
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix nixos/nixos-homepage#255

###### Motivation for this change

literalExample is assumed to take a string argument. When this is not the case both nixos-option utility and the nixos option webpage render the example wrong.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83633
base-commit: 3f0a792feb5a25a4579fd99ab07f14736a495ed7

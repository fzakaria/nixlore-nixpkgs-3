From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add easyrsa
Date: Wed, 10 Jul 2013 19:09:18 +0000
Message-ID: <736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/736
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easyrsa package is now separated from openvpn. Here's a package with more tight nix intergration.

I was not able to build opensc, that's why this package does not depend on opensc. That's not really that relevant, because most of functions will work just fine wihtout pkcs11-tool

---
GitHub: https://github.com/NixOS/nixpkgs/pull/736
base-commit: 5a58b0e57a13e18e70dd3cca6481e81e7e86da74

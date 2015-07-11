From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update io.js (v2.3.3 -> v2.3.4)
Date: Sat, 11 Jul 2015 17:05:14 +0000
Message-ID: <8750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8750
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This alone does **not** fix CVE-2015-1793. For that, the [openssl 1.0.2 package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/openssl/1.0.2.x.nix) needs to be updated. There's an [update](https://github.com/NixOS/nixpkgs/commit/5e156b9db78a7639c7a7de6964b7a9188431f895) on staging.

The only user facing change is "npm: Upgraded to v2.12.1".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8750
base-commit: 6d457c60bb71030b533b494a8dad260fa2274ae3

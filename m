From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] callCabal2nix: Fix filtering for non-cleanSourceable sources.
Date: Wed, 28 Feb 2018 19:24:21 +0000
Message-ID: <36141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36141
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What was here before wasn't correct anyway, and now it works in
restricted mode.

Fixes #35207

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36141
base-commit: edf0a762117c589eece24b5cbcef11f0ebcc9011

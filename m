From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Revert "haskellPackages.{SC,sc}alendar: nullify to fix ofborg eval"
Date: Tue, 26 Dec 2017 21:26:03 +0000
Message-ID: <33089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33089
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#33077. Don't null out  packages! `meta.broken = true` is the API we've been using this for a long time and I didn't get any memo that said that this had been changed.

Cc: @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33089
base-commit: 92cdd7d3ae556575f6bde88d0daa27cc8eb04971

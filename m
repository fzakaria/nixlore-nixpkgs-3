From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellSrc2nix: Change sha arg when sha256 is null.
Date: Sat, 04 Mar 2017 18:20:02 +0000
Message-ID: <23495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23495
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it just fails due to no nix-prefetch-url

@peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23495
base-commit: 56e71f62dc49e64fcd37768cc7d1ec219d4990e6

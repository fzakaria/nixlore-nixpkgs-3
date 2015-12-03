From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] murmur: sslCa and extraConfig options.
Date: Thu, 03 Dec 2015 01:40:19 +0000
Message-ID: <11419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11419
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the `sslCa` option which is essential for users who's certificate isn't in their root store as well as the `extraConfig` option which allows users to add arbitrary options to their config file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11419
base-commit: 1d4b4dc8b6f39a76f6b2a53c017852b04696a1aa

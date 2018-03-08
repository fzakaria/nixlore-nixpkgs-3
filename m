From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Remove some of the majorVersion pattern
Date: Thu, 08 Mar 2018 05:47:35 +0000
Message-ID: <36490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36490
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to remove the majorVersion pattern from the repository, because it makes it harder to automatically update packages. These commits work toward that.

All these packages built for me on NixOS after the changes. Only `monitoring-plugins` actually changes, because it had the slightly wrong version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36490
base-commit: 05412c95da24b1f6eada4f260eca0bd6dc83c8c2

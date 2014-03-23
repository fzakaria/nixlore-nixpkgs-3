From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Openbox: Added wrapping for XDG_DATA_DIRS
Date: Sun, 23 Mar 2014 10:56:08 +0000
Message-ID: <2007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2007
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes issue with Openbox failing to start due to not finding its default
theme by correctly setting XDG_DATA_DIRS for the Openbox binaries

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2007
base-commit: ae8a8b5deb305e2e8884d9f34a91a7ab28b62b1b

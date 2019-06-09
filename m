From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bind: drop a darwin-specific patch
Date: Sun, 09 Jun 2019 07:38:42 +0000
Message-ID: <62882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62882
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch didn't apply since 9.12 -> 9.14 (26026c3).
I'll hope it's not needed anymore (and let Borg verify that).
It was reportedly just a configure-time error: e4602677.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62882
base-commit: 4d2bd93da80ea943c49a76f96448ba6d6a85d936

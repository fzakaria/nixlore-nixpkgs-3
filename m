From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] truecrypt: fix build with gcc6 patch
Date: Mon, 04 Sep 2017 16:27:50 +0000
Message-ID: <28982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28982
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build was failing with gcc 6.4.0; pinning to gcc5 (gcc-5.4.0)
allows the build to complete.

Fixing as part of #28643.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28982
base-commit: 8e37e744d2c24d9eb733718786d33ec57613a05b

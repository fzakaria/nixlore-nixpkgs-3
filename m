From: "doublec" <doublec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update GNU lightning to 2.0.4
Date: Wed, 02 Jul 2014 03:11:15 +0000
Message-ID: <3156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3156
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing definition for GNU lightning fails to download the file. It looks like it has been removed from archives. This updates to the latest lightning version. Tested with the aliceml package which uses it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3156
base-commit: f666bf4ddf3f5f50cad6e17907dae53d545444d0

From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Eliminate "libtool" buildInput for Crypto++
Date: Wed, 04 Feb 2015 21:24:37 +0000
Message-ID: <6157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6157
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the libtool derivation pulled in previously is invalid. It lacks the `-static` flag that Crypto++ uses.

See #6150.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6157
base-commit: 066d6146fc4d84848095b2633d4a82330c271121

From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Bootstrap tools improvements to cross-compile for ARM
Date: Thu, 05 Feb 2015 20:48:24 +0000
Message-ID: <6184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6184
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With all these patches, it is possible to cross-compile working bootstrap tools for ARMv7 (and presumably also v6 and v5).

NOTE: Somebody with the authority should rebuild the tools for the ARM architectures and update the download URLs. I've set download links to my own builds (armv6,v7) which is probably not okay to merge.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6184
base-commit: dee90b2c251aebb4557f1d0fb55c40cf67e85381

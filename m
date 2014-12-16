From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Compile binary utility in xf86videointel
Date: Tue, 16 Dec 2014 09:08:10 +0000
Message-ID: <5352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5352
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added build dependencies so intel-virtual-output binary gets generated.

intel-virtual-output is a recent addition to the driver, useful in cases like
laptops using NVidia's Optimus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5352
base-commit: 80838029ac4312b378270df363dc17ed54d21eae

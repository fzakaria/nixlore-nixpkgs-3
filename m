From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update facetimehd for 4.8
Date: Mon, 10 Oct 2016 01:04:21 +0000
Message-ID: <19410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19410
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The facetimehd kernel driver for 16.09 doesn't compile on the 4.8 series kernel. An upstream fix is available, see: https://github.com/patjak/bcwc_pcie/issues/92

We should update master to `mainline`, and backport the patch somehow to 16.09.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19410

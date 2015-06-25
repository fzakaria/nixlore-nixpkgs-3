From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vigra: 0.9.0 -> 0.10.0
Date: Thu, 25 Jun 2015 21:08:33 +0000
Message-ID: <8507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8507
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch updates vigra to version 0.10.0. Further it adds support for openexr enabling HDR processing. Currently hugin fails producing HDR images because it is using vigra for this. This patch will fix this as well.

@viric

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8507
base-commit: f5f24dd95afd5603f495a3c64c5be42cad49c063

From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] E prover: do not build the manual
Date: Thu, 25 Jun 2015 21:35:52 +0000
Message-ID: <8509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8509
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rationale: closure size is 4201.25 MiB (see http://hydra.nixos.org/build/23289679#tabs-details), which is way too much (it seems that the manual depends on texlive-extra). And the manual is available online: http://www4.in.tum.de/~schulz/WORK/E_DOWNLOAD/V_1.8/eprover.pdf

cc @7c6f434c maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8509
base-commit: f5f24dd95afd5603f495a3c64c5be42cad49c063

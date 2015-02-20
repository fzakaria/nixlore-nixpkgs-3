From: "pakhfn" <pakhfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Ddccontrol
Date: Fri, 20 Feb 2015 14:07:23 +0000
Message-ID: <6472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6472
X-GitHub-Login: pakhfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a package for DDCcontrol (a tool for changing monitor brightness, contrast, etc. using ddc protocol). It needs an older version of automake (automake <=1.11.1) to rebuild configure script. I have added a package for automake 1.10.3.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6472
base-commit: 3391728c63e985bdbd7100c3563604f4c4373be0

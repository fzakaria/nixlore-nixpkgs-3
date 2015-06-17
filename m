From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Make it possible to boot NixOS from a SCSI Disk on KVM"
Date: Wed, 17 Jun 2015 17:18:59 +0000
Message-ID: <8371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8371
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just realized that since this pull request was targeting specific hardware profile, I need to apply it to `all-hardware` as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8371
base-commit: 3d2a2fdd6ff836219c0003e9a105e5c8258bde3e

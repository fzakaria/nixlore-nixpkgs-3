From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add optional backends to matplotlib.
Date: Mon, 22 Dec 2014 17:10:37 +0000
Message-ID: <5437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5437
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit allows configuration of a few optional backends to the matplotlib package. Compatible with the old `pythonPackages.matplotlib` derivation since Ghostscript is enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5437
base-commit: e93c528a01af57caa1371c660a95be42f8e9411b

From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Build i686 mesa with llvm 3.4
Date: Mon, 21 Sep 2015 20:34:17 +0000
Message-ID: <9983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9983
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the quake3 test.
It was suggested in #9471 that llvm 3.7 might also fix this. Would backporting 3.7 from master be a better approach? Is this fix good enough for 15.09?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9983
base-commit: 7870f20941b482413deb2de5d3b41d98435381ec

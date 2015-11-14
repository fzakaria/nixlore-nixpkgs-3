From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lighttpd: fix mod_rewrite appearing twice
Date: Sat, 14 Nov 2015 14:46:40 +0000
Message-ID: <11019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11019
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mod_rewrite was included twice by the exact mechanism that prevents multiple inclusions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11019
base-commit: e4feccce818416c39c8e86e6f9ac01674ad98c88

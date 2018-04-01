From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildGoPackage: use a separator when joining extraSrcPaths together
Date: Sun, 01 Apr 2018 16:52:03 +0000
Message-ID: <38301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38301
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise they get mashed together into a single string.

/cc @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38301
base-commit: 7513208cd33e87eb1d66e4663232a3242e6818dd

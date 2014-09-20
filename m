From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] General Apache Commons reshuffling
Date: Sat, 20 Sep 2014 06:21:06 +0000
Message-ID: <4181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4181
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added:
- commons-math
- commons-compress
- commons-io
- commons-lang

I moved:
- commons-fileupload (used to be jakarta, but that name is looooong gone)

I removed
- commons-regexp (nothing uses it anymore, and the project is retired)

Everything is still binary until I get the maven builder working (#4179)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4181
base-commit: d9716fb64285e0c1a01eb7179c4a8d13da39e853

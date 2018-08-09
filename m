From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sysvtools: fix build
Date: Thu, 09 Aug 2018 19:35:12 +0000
Message-ID: <44834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44834
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mountpoint from utillinux is now preferred, not installed anymore in sysvinit

See http://git.savannah.nongnu.org/cgit/sysvinit.git/commit/?id=3cb95c83714161a18f140814eece9345aebb42c0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44834
base-commit: 100297e7157e4a4fe81d40b80fa71b2cf1934bd3

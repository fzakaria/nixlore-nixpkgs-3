From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] kernel and openssh update for release-16.03
Date: Sat, 12 Nov 2016 10:00:07 +0000
Message-ID: <20359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20359
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it was discussed in #20226 I'm sending a set of patches for release-16.03. This set contains updates of
* openssh (7.2p2 -> 7.3p1 including CVE-2016-8858 and https://bugzilla.redhat.com/show_bug.cgi?id=1380296).
* kernel (4.4.30 -> 4.4.31)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20359
base-commit: 5a090dd515d750c04cab3daf6f963b7600fdb465

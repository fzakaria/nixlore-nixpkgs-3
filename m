From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] future proof the wireshark source path
Date: Sun, 15 Nov 2015 20:42:50 +0000
Message-ID: <11040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11040
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the src/ directory only has the release version, so the ebuild breaks upon every release

the all-versions sub-dir won't have the same problem

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11040
base-commit: e136ce10bbfe438e2f09bd62823f53b8e37bd33e

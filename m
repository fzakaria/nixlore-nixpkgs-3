From: "pesterhazy" <pesterhazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Make dynamic inventory script ec2.py work
Date: Mon, 04 May 2015 07:22:42 +0000
Message-ID: <7682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7682
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ansible's official dynamic inventory script for AWS, ec2.py, requires python library `six` to work properly. This commit adds the library as a dependency.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7682
base-commit: 65775f9a0e2064c1eabd94e0c69694533fbab80b

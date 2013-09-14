From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libvirt: update to 1.1.2
Date: Sat, 14 Sep 2013 08:40:12 +0000
Message-ID: <963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/963
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update features the lxc user namespaces, so you can run lxc containers securely if USER_NS(which requires disables FS_XFS currently) is enabled in kernel. Also the patch included is currently neede, so securityfs does not get mounted if in user namespaced container.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/963
base-commit: 35cd18503e1c124955629a6071a2899d04f845a1

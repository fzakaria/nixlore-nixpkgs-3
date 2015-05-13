From: "joamaki" <joamaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] VMWare guest support and open-vm-tools package
Date: Wed, 13 May 2015 08:37:24 +0000
Message-ID: <7829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7829
X-GitHub-Login: joamaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the open-vm-tools package without the kernel modules and
a service configuration for the vmtoolsd service. 

With this you get copy'n'paste support and monitor resolution automatic
resizing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7829
base-commit: 70c79fa2082b62556b64c9492ab5ddb788610b2a

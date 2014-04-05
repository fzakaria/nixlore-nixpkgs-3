From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Make the kernel build and initrd generation binary repeatable
Date: Sat, 05 Apr 2014 06:44:32 +0000
Message-ID: <2128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2128
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel includes the build timestamp, and the cpio initrd file contains timestamps for files.

These changes fixes those two issues.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2128
base-commit: 13bef7f4034dd8f81542151c770fc22376244e90

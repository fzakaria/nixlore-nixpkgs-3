From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_f2fs_module:_add_crc32_dependency_to_initrd_kernel_?= =?utf-8?q?modules,_closes_#2=E2=80=A6?=
Date: Thu, 23 Feb 2017 00:15:38 +0000
Message-ID: <23096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23096
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…3093

f2fs.fsck depends on crc32 module being present in the initrd system,
otherwise, if f2fs is used as the root disk, the system is unbootable.

###### Things done
- Built on platform(s)
   - [x] NixOS
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23096
base-commit: 15c05ad21374f02c0b8de9c9f43ca9c143fb77d7

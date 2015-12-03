From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virt-{manager,inst}: Fix glance dependency
Date: Thu, 03 Dec 2015 21:40:03 +0000
Message-ID: <11445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11445
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 710b350b8e012554a5fa0494571c0835223aca98 `glance` has been
replaced in favor of `glanceclient`. This commit fixes the resulting
eval error.

Built and tested locally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11445
base-commit: 634c9db4c22d319462304c4a63fe7d4d88c906ce

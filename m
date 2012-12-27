From: "Rotsor" <Rotsor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Updated sysprof from 1.0.12 to 1.2.0.
Date: Thu, 27 Dec 2012 01:04:16 +0000
Message-ID: <230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230
X-GitHub-Login: Rotsor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the sysprof package. I've removed 1.0.12 because it was failing to build.
This change also allowed to simplify the expression because 1.2.0 no longer
includes a kernel module.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230
base-commit: b21cee6f63cbbf26adb3677071d8cda597f38afa

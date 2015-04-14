From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [nixos] agetty: Add autologinUser config option
Date: Tue, 14 Apr 2015 07:57:31 +0000
Message-ID: <7372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7372
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option causes the specified user to be automatically logged in at
the virtual console. Tested on x86_64 in virtualbox.

It might be useful to set `autologinUser = "root"` for the installation CDs as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7372
base-commit: b1730f47e0ff36ae5128e94c9ba20b829348a707

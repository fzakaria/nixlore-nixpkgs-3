From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Power Management should be disabled in VirtualBox demo (especially suspending)
Date: Mon, 05 Mar 2018 16:59:57 +0000
Message-ID: <36348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36348
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When KDE suspends, I get a permanent black screen in VirtualBox. The only way to fix is to restart the VM. This is apparently from KDE's power management. I am able to do this manually through the "system settings" UI but I would like for this to be permanent and apply to all VirtualBox demos.

Is there an easy way to disable this in NixOS configuration?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36348

From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox headless mode
Date: Wed, 15 Jul 2015 11:23:37 +0000
Message-ID: <8834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8834
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [VirtualBox docs](https://www.virtualbox.org/manual/ch02.html#install-linux-host) Qt and SDL are not required when only headless mode is used. Would be nice to implement `headless = true` config switch for VirtualBox. This can reduce size when deploying to virtualbox in NixOps on EC2, for example.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8834

From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] system-path: set implicitly installed packages to be low-priority
Date: Wed, 26 Dec 2018 14:36:08 +0000
Message-ID: <52930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52930
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aim is to minimize surprises: when the user explicitly installs a package in their configuration, it should override any package implicitly installed by NixOS.

I'm half-wondering whether this should go through the RFC process, but I'd guess it's not of a large enough change to deserve it. If you think it should, please say so :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52930
base-commit: cb5bc310d36e80a4f5be28c9b7da573b6da86959

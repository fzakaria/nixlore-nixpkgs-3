From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix nixos-install when running outside NixOS.
Date: Tue, 28 Apr 2015 06:47:30 +0000
Message-ID: <7603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7603
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to issues with environmental variables, nixos-install failed to install when
the host operating system wasn't NixOS. This broke bootstrapping from Debian.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7603
base-commit: 09602f7f39cddab281189e0d9e947797aceb2513

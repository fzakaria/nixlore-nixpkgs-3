From: "travisbhartwell" <travisbhartwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] atom: 0.187.0 -> 1.0.0
Date: Fri, 19 Jun 2015 21:36:16 +0000
Message-ID: <8421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8421
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to latest.  Added buildEnv path dependency on systemd because of libudev dep.
Updated the path in the desktop file so it can be launched from the desktop file.
Removed unnecessary lintian directory, artifact of Debian package.

Tested that it installs and launches on my NixOS machine, running the unstable channel.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8421
base-commit: 7bf25187bc0e8e26fa677fee7509a6d87665505c

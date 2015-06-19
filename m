From: "travisbhartwell" <travisbhartwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] atom-shell: renamed to electron and updated 0.19.1 -> 0.28.2
Date: Fri, 19 Jun 2015 21:37:36 +0000
Message-ID: <8422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8422
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added systemd to buildEnv path because of new libudev dependency.
Renamed package to reflect upstream name change.  Added note to effect in release notes.

Tested that I could install and launch on my NixOS machine running the unstable channel.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8422
base-commit: 7720c7d75fac24827c365a1565a1c950c6576984

From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidiabl: fix for kernel >= 4
Date: Fri, 02 Oct 2015 03:53:32 +0000
Message-ID: <10174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10174
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch allows `nvidiabl` to compile with `linux >= 4`, while still continuing to compile with older versions. I tried locally with `linuxPackages` (3.18) and `linuxPackages_4_2`.

The patch has been reported upstream already https://github.com/guillaumezin/nvidiabl/pull/105

I would appreciate it if this patch can find its way into the `release-15.09` branch too (assuming that's where the `nixos-15.09` gets its updates from).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10174
base-commit: 9594fcf5eca4c4d97d0e76ea97982a7fb271c7ff

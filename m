From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Wrap k3b with PATH to required tools
Date: Tue, 25 Mar 2014 23:33:53 +0000
Message-ID: <2039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2039
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3b needs tools from `cdrkit`, `cdrdao` and `dvdplusrwtools` at runtime. This patch wraps the `k3b` and `k3bsetup` executables with the paths to the tools they need so the tools need not be installed in a user's profile.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2039
base-commit: 58857096fb679848730892d3f939be471e185cd1

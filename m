From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitea: backport latest releases to release-19.09
Date: Sun, 05 Jan 2020 14:00:28 +0000
Message-ID: <76983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76983
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gitea upstream [does not backport security fixes to old version branches.](https://discourse.gitea.io/t/security-maintenance-backporting-policy/1772/2) So the 1.9.x version currently present in release-19.09 is likely to contain several known bugs.
I suggest backporting the 1.10.x releases to NixOS stable as well. Alternatively, security patches could be picked and backported individually, but that's probably too much effort for avoiding a minor release bump.

/cc @disassembler @kolaente

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76983

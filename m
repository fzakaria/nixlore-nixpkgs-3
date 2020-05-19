From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switch p7zip to actively maintained fork
Date: Tue, 19 May 2020 07:17:01 +0000
Message-ID: <88147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88147
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The original P7zip was last updated over [3 years ago](https://sourceforge.net/projects/p7zip) and has accrued security vulns in the meantime. It has been (correctly) marked as insecure in [the package definition](https://github.com/NixOS/nixpkgs/blob/38d043b116478af3e31d1f7089b351754e4c6226/pkgs/tools/archivers/p7zip/default.nix), but it would be of more use if it were replaced by a fork that fixed these problems. I suggest [this one](https://github.com/szcnick/p7zip), as it seems to be the most actively maintained.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88147

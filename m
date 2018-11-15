From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: automatically set nix.buildCores
Date: Thu, 15 Nov 2018 00:06:15 +0000
Message-ID: <50376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50376
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we set `nix.maxJobs = lib.mkDefault 12;` for a 12 thread processor after hardware scan. I think we should also set `nix.buildCores = 12;` or else everything uses -j 1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50376

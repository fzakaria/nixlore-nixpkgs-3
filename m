From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] mesa-glu: use HTTPS instead of FTP
Date: Sat, 18 Apr 2020 02:59:25 +0000
Message-ID: <85477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85477
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTP is often blocked by firewalls and is generally slower and less secure than HTTPS.

No change to `src` hash. Validated with nix-build -A mesa_glu.src --check and by
putting a wrong hash and validating it prints back the correct hash.

(cherry picked from commit ba8c11651963c0182658d5ad9cfd70b24c4f64d2)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85477
base-commit: 2e08e8cb2602b87b367320cdc26391be13e8c5d5

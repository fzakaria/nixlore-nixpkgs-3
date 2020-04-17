From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa-glu: use HTTPS instead of FTP
Date: Fri, 17 Apr 2020 15:42:11 +0000
Message-ID: <85448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85448
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTP is often blocked by firewalls and is generally slower and less secure than HTTPS.

No change to `src` hash.  Validated with `nix-build -A mesa_glu.src --check` and by putting a wrong hash and validating it prints back the correct hash.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85448
base-commit: bc138f407f9cc1206dd13aa233f2d870936e10bd

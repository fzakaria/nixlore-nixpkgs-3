From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] udisks2 service: Fix ExecStart path
Date: Sun, 05 Jul 2015 18:59:06 +0000
Message-ID: <8656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8656
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that with the latest update to `udisks2`, the ExecStart path
for the daemon changed from `/lib/udisks2/` to `/libexec/udisks2/`. This
commit reflects that change for our purposes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8656
base-commit: df4fb819beea9d3cf431ec6f12cbb8ec04c8bd37

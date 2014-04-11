From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Unbreak symlinks in initrd.
Date: Fri, 11 Apr 2014 22:11:51 +0000
Message-ID: <2212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2212
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cpio cleaning was not safe.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2212
base-commit: b21853f2550db54a9494e51bc51274a23e54a57f

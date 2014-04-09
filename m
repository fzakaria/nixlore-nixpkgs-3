From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make __DATE__/__TIME__ deterministic when NIX_ENFORCE_PURITY=1
Date: Wed, 09 Apr 2014 15:16:43 +0000
Message-ID: <2187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2187
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretend that gcc cannot figure out the current date/time when NIX_ENFORCE_PURITY is set.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2187
base-commit: e35c2f6d4c8467de94afcf9187c97730341c30ab

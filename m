From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make perl 5.16 binary deterministic.
Date: Mon, 07 Apr 2014 06:09:22 +0000
Message-ID: <2156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2156
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perl is part of the bootstrap environment.  For security it is important that it has binary determinism.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2156
base-commit: e35c2f6d4c8467de94afcf9187c97730341c30ab

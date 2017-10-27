From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixUnstable: rename to nix-unstable
Date: Fri, 27 Oct 2017 23:11:50 +0000
Message-ID: <30880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30880
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra @shlevy The fact that `nixStable` and `nixUnstable` are both named `nix` confuses users of nixpkgs who do selective updates: they always see e.g. `nix-1.11.8 < 1.12pre5619_346aeee1` in `nix-env -qc` and never update it: #30834 (another report in IRC). Could we rename unstable Nix to `nix-unstable`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30880
base-commit: 8634a2e2c5926ba4ff1dc0c79c977bb28dc44da0

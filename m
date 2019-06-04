From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eudev: use utillinuxMinimal
Date: Tue, 04 Jun 2019 12:56:30 +0000
Message-ID: <62658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62658
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably, the target audience for eudev are people who wish to avoid pulling
in systemd for whatever reason; it makes sense then to make the default build
not pull in systemd via utillinux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62658
base-commit: 0c2eff0539993f330f0cd014549bf9aae18cec69

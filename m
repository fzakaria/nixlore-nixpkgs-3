From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Slurm module
Date: Sun, 01 Mar 2015 01:17:36 +0000
Message-ID: <6611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6611
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `slurm`.
Also added service for `munge`. Because `slurm` needs it.
Need advises :mag_right:
Going to implement a fully customizable way to configure `slurm`.
Please check the `config.systemd.services.<name>` part, because that's my first experience in this type.
Locally have tested and it seems to work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6611
base-commit: 3ed077a69bf49d3b92fc8f592bbce29f7babb866

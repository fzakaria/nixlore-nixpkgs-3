From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel: enable MLX5_CORE_EN when possible
Date: Tue, 30 Oct 2018 16:30:50 +0000
Message-ID: <49470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49470
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra's builders from Packet.net use this option a lot, causing
lots of slow deploys.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49470
base-commit: 1873e39acfdde68249314e757de6e35c0667812f

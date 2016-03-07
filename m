From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_chromiumos_3_14: kernel option fix
Date: Mon, 07 Mar 2016 19:36:22 +0000
Message-ID: <13745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13745
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like ChromiumOS kernel doesn't support this option, so I set it explicitly off. The other kernels should not be affected by this commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13745
base-commit: 04573b82bc09ba115ea30ea7a5088a2c63b2a45d

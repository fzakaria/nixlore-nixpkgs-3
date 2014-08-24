From: "lynxlynxlynx" <lynxlynxlynx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-install.sh: added --root parameter
Date: Sun, 24 Aug 2014 13:58:01 +0000
Message-ID: <3758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3758
X-GitHub-Login: lynxlynxlynx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously:
- setting the mountpoint was only possible through an environment variable
- a discrepancy from nixos-generate-config, which has --root

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3758
base-commit: c77fde78100b9a92c173a5744467edd24a872e2e

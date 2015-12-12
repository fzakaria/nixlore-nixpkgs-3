From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libvirtd: Do not overwrite existing config files
Date: Sat, 12 Dec 2015 14:48:34 +0000
Message-ID: <11658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11658
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User might have changed configuration files kept currently in /etc/.
This commit ensures the existing files are not overwritten

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11658
base-commit: fb21fe3001a093b93b7a900388fe18b27ff792ac

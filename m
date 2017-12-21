From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wakatime: Explicit `checkPhase`
Date: Thu, 21 Dec 2017 11:18:37 +0000
Message-ID: <32935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32935
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual tests write to the filesystem and lead to errors, so I replaced them with a different sanity check for the version

Related #32244

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32935
base-commit: 16467a0ff77421866e46570ebdf35b6c9d372be1

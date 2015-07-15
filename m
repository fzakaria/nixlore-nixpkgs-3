From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hawknl and fakenes: delete abandonware
Date: Wed, 15 Jul 2015 14:59:56 +0000
Message-ID: <8841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8841
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hawknl is abandonware: the project website now belongs to a completely
different entity and the source url returns 404. There are no mirrors.

This patch also deletes fakenes, the only reverse dependency of
hawknl in nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8841
base-commit: 2926f3aa2c18549b8ce895b4056d48598d78d0ac

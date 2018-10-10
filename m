From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grub: fetch from HTTPS instead of FTP; update meta
Date: Wed, 10 Oct 2018 01:49:51 +0000
Message-ID: <48137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48137
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HTTPS is unlikely to be worse and is often better than FTP. Aside from being
faster, there are many networking setups where outgoing FTP traffic is blocked.

`sha256` is unchanged; no rebuilds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48137
base-commit: dd428b8f5f5a4790f16aa2377a38a72297ed3249

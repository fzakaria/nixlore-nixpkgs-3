From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Haskell-ng: don't use cpphs by default on darwin
Date: Thu, 15 Jan 2015 21:42:01 +0000
Message-ID: <5792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5792
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti not sure if I missed this originally, or if it was just changed, but we don't need `cpphs` on darwin (it in fact breaks `regex-tdfa-rc`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5792
base-commit: f93ce4faf1d7660458dc73e50c4e5a1ae7d32e9b

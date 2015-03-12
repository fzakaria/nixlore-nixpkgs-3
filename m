From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cupsd: rename `cupsd.service` to `cups.service`
Date: Thu, 12 Mar 2015 06:05:57 +0000
Message-ID: <6767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6767
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how the service is called in other distros. Plus, fixes wrong dependency of `cups-browsed.service`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6767
base-commit: ce0a5ab6c27bc735203a24d12e1108c251bae522

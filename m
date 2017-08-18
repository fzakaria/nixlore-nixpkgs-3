From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mercurial: remove hardcoded linux-only cacert
Date: Fri, 18 Aug 2017 22:17:38 +0000
Message-ID: <28382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28382
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no more needed since the introduction of NIX_SSL_CERT_PATH.
Furthermore, it breaks on darwin because the path does not exist.

Fixes #27928.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28382
base-commit: d8b02ef3592a73cf08153455ddff564657e5baa1

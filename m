From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] taskserver: Export pki generator script
Date: Tue, 06 Oct 2015 11:34:45 +0000
Message-ID: <10251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10251
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generator script needs "certtool" in the PATH, so we export gnutls
(which provides the "certtool")

The scripts live in $out/bin/pki now and the relative pathes inside them
are patched to be absolute pathes.

---

Feedback welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10251
base-commit: 5c66135b25cb73f64a52bf1a580445b8e607a20c

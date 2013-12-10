From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make stdenv build on Debian Squeeze
Date: Tue, 10 Dec 2013 16:32:08 +0000
Message-ID: <1354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1354
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass SHELL=${stdenv.shell} to make in acl and attr.
This is needed, as both of those packages assume SHELL is bash-like,
and it's dash od Debian.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1354
base-commit: 393dcd9c84e104ab7ff7e35f5612dc221e58d29b

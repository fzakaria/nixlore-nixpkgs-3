From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lorri: reserve attribute name
Date: Fri, 26 Apr 2019 14:16:35 +0000
Message-ID: <60268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60268
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lorri is a nix-shell replacement for project development.
Since it’s public beta announcement was noticed by many people, they
are going to assume it is available from nixpkgs. We lead them to the
installation instructions while the tool is not yet ready for nixpkgs.

Related-issue: https://github.com/NixOS/nixpkgs/pull/60211

- [x] tested warning thrown when the user tries to build lorri.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60268
base-commit: b63c99659e6b18771c734be0d320008d4b548929

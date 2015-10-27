From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] atom: add gvfs/bin to wrapper PATH
Date: Tue, 27 Oct 2015 08:06:07 +0000
Message-ID: <10640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10640
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Atom deletes files by invoking `gvfs-trash`. Without it, deletions fail silently.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10640
base-commit: 950261bb9a4bcc1ae959b76e8ee0f1c52819c304

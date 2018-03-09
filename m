From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] nix: Replace busybox-sandbox-shell with Bash
Date: Fri, 09 Mar 2018 16:50:59 +0000
Message-ID: <36669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36669
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of playing a cat-and-mouse game of finding out what feature we
managed to miss enabling in our own variant of busybox shell, just
use a minimal version of Bash.

At current point the Bash version is roughly 500 kB bigger.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36669
base-commit: ed3ad74a4862f4c97be6f1ff01185416eecaea41

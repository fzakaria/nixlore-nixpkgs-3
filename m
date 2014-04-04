From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation about single-user mode and read-only /nix/store
Date: Fri, 04 Apr 2014 19:29:54 +0000
Message-ID: <2126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2126
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It says to `chgrp nixbld /nix/store`, but this is not possible because /nix/store is mounted read only.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2126

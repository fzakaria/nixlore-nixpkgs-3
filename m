From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/make-iso9660-image: Fix storeContents documentation
Date: Fri, 18 Oct 2019 18:50:50 +0000
Message-ID: <71355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71355
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`packages` was renamed to `storeContents` in
668c146e33291e933ccfb19fd39fab9cd2b7900d, but this comment
describing its purpose was not updated to match.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71355
base-commit: a45785a7b39895c51e69ef39eb9ae8c997ac282f

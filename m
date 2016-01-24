From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-packages: properly set postPatch
Date: Sun, 24 Jan 2016 18:36:35 +0000
Message-ID: <12598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12598
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing code overrode the postPatch, instead of combining the
jailbreak commands with the user supplied postPatch.

/cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12598
base-commit: 700e4aebdca96e6e81a5956de59ff16b8347e596

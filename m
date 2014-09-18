From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix the new Ruby interpreters (fixes #3509).
Date: Thu, 18 Sep 2014 15:51:20 +0000
Message-ID: <4147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4147
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruby >= 2.1.0 will try to download config.{sub,guess} if not already present.
This provides both files in a pure manner, and also deletes the download script
to prevent any future confusion.

(Fixes #3509)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4147
base-commit: 1fe2905b26aba31ce5ad4e5402b2076b2d31889f

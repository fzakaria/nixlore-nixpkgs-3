From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'features.h' file not found
Date: Mon, 13 Apr 2020 23:58:51 +0000
Message-ID: <85188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85188
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing in the vein of https://github.com/NixOS/nixpkgs/issues/84552

If you see `'features.h' file not found`, you probably don't have glibc[1] in your include path.

Consider if something you are using happens to be calling say, libclang, and so is missing out on the clang binary wrapper.

[1] https://stackoverflow.com/a/53412982

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85188

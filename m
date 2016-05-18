From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgit2 upgrade broke libgit2-glib and gitg
Date: Wed, 18 May 2016 12:17:16 +0000
Message-ID: <15535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15535
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The update to libgit2 in e958e82 broke compilation of the version of libgit2-glib, and thus gitg.
### Steps to reproduce

Try to build it from `master`.
## Technical details

NixOS on d3da0bd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15535

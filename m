From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Make `overridePackages` extend rather than replace existing overrides
Date: Wed, 12 Oct 2016 22:22:47 +0000
Message-ID: <19496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19496
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes the function more useful as one can always re-import nixpkgs to start afresh.

CC @cstrahan (your new abstraction!) @nbp (held off on doing this because breaking change IIRC) @Mathnerd314 (wanted this)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19496
base-commit: 6d9fe5dc8ae1d4114d2047eb9d0eb16696714dc5

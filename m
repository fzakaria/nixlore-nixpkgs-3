From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] traceSeq, traceValSeq, deprecate strict
Date: Sun, 26 Jun 2016 00:09:15 +0000
Message-ID: <16506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16506
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helpful debugging functions for seeing what attribute sets evaluate to, see https://github.com/NixOS/nixpkgs/issues/13631.

Deprecate the superseded function `strict` while replacing its implementation with the “new” builtin `seq`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16506
base-commit: de45c8d674e44583079b26f9215384a55c7bd60f

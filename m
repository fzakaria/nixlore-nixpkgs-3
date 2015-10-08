From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] replace path to perl interpreter in recoll filter (closes #10286)
Date: Thu, 08 Oct 2015 11:04:30 +0000
Message-ID: <10287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10287
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces a dependency on `perl` and replaces every occurance of `/usr/bin/perl` with path to the `perl` derivation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10287
base-commit: b4603f8275a4e5ec58cc188901da98aeae323d8a

From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [18.03] oraclejdk8psu: mark as insecure
Date: Sat, 06 Oct 2018 09:36:28 +0000
Message-ID: <47959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47959
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup of #43842 (cc @srhb).

This is a sort port of 4d6f880 (#43811) to 18.03. The mentioned issues are not
being fixed in the release. The CPU release should be used instead.

Since someone might still need the PSU version it will just be marked as
insecure allowing the user to whitelist it, if required.

Acquiring the files required for testing this requires some Oracle Voodoo. Since we are only marking them as insecure (with a bit of indirection) this should be fine as is.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47959
base-commit: bfa517dc1006e009b468339e7fa1631fb2bd4e18

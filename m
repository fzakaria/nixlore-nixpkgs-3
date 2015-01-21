From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update HPLIP and fix for CUPS 1.7
Date: Wed, 21 Jan 2015 13:59:38 +0000
Message-ID: <5886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5886
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the HP printer/scanner/fax drivers to the latest version (3.14.10) which is required to support CUPS 1.7. The old drivers had been failing for some time after the CUPS upgrade. This update also fixes the proprietary binary printer driver again; it should be safe to update HPLIP in the future without breaking the plugin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5886
base-commit: 62d0ad3ce088c054b88548e53ecab184b7825625

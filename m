From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUPS doesn't show available printers
Date: Tue, 16 Dec 2014 12:33:52 +0000
Message-ID: <5354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5354
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CUPS web interface (`http://localhost:631/`) doesn't show available printers. Tested with 2 different machines and different printers. This worked for me with `nixos-14.11pre52793.4d59ac9` but not with recent versions. This is maybe due to the CUPS update or other changes (like the staging merge some weeks ago).

I think already added printers will work as expected because no one reported an issue. Unfortunately I can't test if already added printers work because of a SSD crash...

Could someone test this? (Remove an existing printer and add it again)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5354

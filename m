From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Plasma 5.5.5
Date: Tue, 01 Mar 2016 19:43:29 +0000
Message-ID: <13597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13597
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates `kde5.plasma` and `kde5_latest.plasma` from Plasma 5.5.4 to Plasma 5.5.5. This is a bugfix release which also fixes a security vulnerability, so I will also open a pull request that backports these changes to `release-16.03`.

I also took this opportunity to consolidate the KDE 5 packages under `desktops/kde-5`. I was complaining on the mailing list about the lack of organization in Nixpkgs, so I decided I should get my own house in order.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13597
base-commit: bf4cafd1ddbd7c396a9df6a5d0fb02f2b7d21896

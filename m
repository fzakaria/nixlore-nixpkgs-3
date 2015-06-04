From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix firefox-bin icon path
Date: Thu, 04 Jun 2015 06:25:03 +0000
Message-ID: <8166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8166
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the old icon path didn't exist, at least not on my branch.

This commit points the desktop file to the highest-quality icon I could find in the install path.  The highest resolution under the old `chrome/icons/default` path was 48px.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8166
base-commit: a714ddcbd588432906497347b9613b6a32fca920

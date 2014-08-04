From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Zotero version bump
Date: Mon, 04 Aug 2014 18:50:53 +0000
Message-ID: <3462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3462
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request has a minor version bump for Zotero. Also, because upstream doesn't update frequently enough, the Firefox version bump has left us without a suitable version of xulrunner. Again. This has been happening like clockwork recently, so I'm pulling Firefox 30 back in. We can drop it after Zotero upstream updates.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3462
base-commit: 285741865951ae08c057272ccf22dbe0c3ad0516

From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lua5_1: Properly name CVE patch
Date: Sun, 27 Oct 2019 10:56:34 +0000
Message-ID: <72076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72076
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the CVE identifier is in the patch name, vulnix knows, that this
package is not affected by the CVE anymore.

fyi @ckauhaus @bhipple

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72076
base-commit: d06a48139fd1538e2dedd6e3f6a98a41045644ed

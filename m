From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Folly: add package
Date: Fri, 07 Nov 2014 23:37:20 +0000
Message-ID: <4882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4882
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs, among others, libiberty which has no official releases and is typically provided with whatever package uses it. I've added a package which builds gcc 4.8 version -- this works fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4882
base-commit: da140fb27ad98ca64e791235cb1cbc487efb16be

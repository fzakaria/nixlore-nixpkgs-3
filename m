From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Support L2TP in NetworkManager
Date: Sun, 29 Mar 2015 02:30:31 +0000
Message-ID: <7060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7060
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the support. I have lost an opportunity to use (and test) it before I finished the package, so I can't test the connection itself now. It looks good, though, and at least tries to find a host. The other problem is growth of NM's closure (maybe we want to modularize the whole NM instead of enabling everything?).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7060
base-commit: d98e0377744513f16e1851e22ba6e8c44f6d58db

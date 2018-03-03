From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Openldap module declarative contents
Date: Sat, 03 Mar 2018 14:36:58 +0000
Message-ID: <36249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36249
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR allows to declaratively set the contents of the LDAP database. I've tested it on my machine by replacing the stock module with the post-PR one, and it appears to work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36249
base-commit: 7a04c2ca296c0698f1c7d5c17be7f931f77691f7

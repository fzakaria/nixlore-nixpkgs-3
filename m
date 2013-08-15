From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gobjectIntrospection: fix build on darwin
Date: Thu, 15 Aug 2013 03:40:39 +0000
Message-ID: <832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/832
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, d374527509657cfeb8499118b26e7605fab8f4d2 re-introduced some old changes made when building on darwin that are no longer needed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/832
base-commit: 11c8ca0a1a48e645825504a0ef78b1d0d6c7052a

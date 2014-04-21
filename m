From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add android ndk support
Date: Mon, 21 Apr 2014 21:14:13 +0000
Message-ID: <2346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2346
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an expression for the android ndk, and I also updated the buildApp expression so it can build ndk based apps, when setting useNDK to true.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2346
base-commit: 3ad27289fc757bdc6eee8d31ba366a433b36f17f

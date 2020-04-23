From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ocamlPackages.dns: 4.4.1 -> 4.5.0
Date: Thu, 23 Apr 2020 17:24:32 +0000
Message-ID: <85878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85878
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adds new dependency `mirage-time` and its associated unix variant.

~~This update currently breaks `jackline`, waiting on upstream to fix it / [my fix](https://github.com/hannesm/jackline/pull/211) to get merged. Just opening this PR already so nobody else needlessly starts working on it :)~~

cc @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85878
base-commit: 9e58c8363b08aa3533b4e7316e25f6da254cf678

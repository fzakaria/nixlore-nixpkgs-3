From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pinentry: fix on darwin
Date: Thu, 26 Mar 2015 17:28:25 +0000
Message-ID: <7007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7007
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcap and qt4 aren't supported on Darwin, but gtk2 is.

Refs 70a8bfb and 8feda47

cc @domenkozar  @wkennington @jwiegley

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7007
base-commit: 4932cae34f12d193aaaa66ed3e37f6ebd18142ed

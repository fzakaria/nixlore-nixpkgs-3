From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin: stringi: fix broken configure on darwin
Date: Fri, 30 Oct 2015 07:32:18 +0000
Message-ID: <10711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10711
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stringi configure doesn't properly detect clang for some reason (configure tries to use clang instead of clang++ for checking existense of c++ libraries) and I couldn't find any configure options to fix it, other than patching the flag used in configure for darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10711
base-commit: a25d7d523eae4c023c4ace3289aa70e00566dc93

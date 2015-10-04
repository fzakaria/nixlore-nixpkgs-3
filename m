From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimproc: Improve build determinism
Date: Sun, 04 Oct 2015 04:47:28 +0000
Message-ID: <10222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10222
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The makefile changes the name of the library that it builds based on
the presence or absence of /lib_/ld-linux_.so.2, which means it can
break when building on non-NixOS systems.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10222
base-commit: 2702f01ee91b264e623ed762c34f3f2d390b3987

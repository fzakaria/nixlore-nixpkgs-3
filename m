From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove nodejs-unstable package
Date: Sat, 19 Sep 2015 13:51:34 +0000
Message-ID: <9942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9942
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was same as the main nodejs package since the given
unstableVersion flag is noop.

Just doing `nodejs-unstable = nodejs` was probably a little bit safer, but nothing else on nixpkgs uses it and if someone does, it's better to just replace it with `nodejs` I think.

cc @cillianderoiste @Havvy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9942
base-commit: 2939cc31a557b65937235f7f7a18aa878ed1218f

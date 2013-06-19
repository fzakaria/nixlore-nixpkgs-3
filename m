From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] irssi: fix build on darwin
Date: Wed, 19 Jun 2013 23:27:25 +0000
Message-ID: <653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/653
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use `gccApple` (so we can cope with `-no-cpp-precompile`)
- add `libintlOrEmpty`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/653
base-commit: 5f28fb15af8729dec259a86b11158fb841c9f795

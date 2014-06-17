From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idris requires jailbreak
Date: Tue, 17 Jun 2014 20:06:23 +0000
Message-ID: <3000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3000
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This relates to e9bbb1ede974470552b260cc6035e376f008ea63: It won't build because idris requires an older version of the `parsers` library.  Setting `jailbreak = true` in the `idris` expression fixed this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3000

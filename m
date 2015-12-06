From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing man pages
Date: Sun, 06 Dec 2015 13:18:37 +0000
Message-ID: <11501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11501
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we automatically check that for each package
- either there exist an output with actual `.[1-9]` files inside
- or the derivation explicitly says that they are not there?

[1] top-level issue #11499

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11501

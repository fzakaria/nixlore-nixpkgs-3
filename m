From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add eid-viewer: Java reader for Belgian eID identity cards
Date: Sat, 22 Nov 2014 02:19:50 +0000
Message-ID: <5077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5077
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All actually useful functions - like authentication - are provided by a more complex PKCS11 library that I hope to add next week (-ish).

But as this is my first PR, and I'm still an utter newb: let's start by adding a very simple tool. Does what it says on the tin, and seems to work for me...

How's my Nix?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5077
base-commit: e5118655804b7cbb85f5487fa86c446068fed46e

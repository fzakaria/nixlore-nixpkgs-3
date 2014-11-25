From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add eid-mw: authenticate & sign with Belgian eID identity cards
Date: Tue, 25 Nov 2014 14:03:18 +0000
Message-ID: <5125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5125
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds limited but useful support for Belgian electronic ID cards.

Limited for now, because:
- While a Firefox extension is included and installed, no effort is made to integrate it. I use Chromium.
- The library should work with all NSS-compatible browsers, but must be registered manually by and for each user. Instructions are included.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5125
base-commit: 8297e09d78d30714f77230fcce22dfa0aaa5aa2a

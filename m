From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] merge master into staging
Date: Sat, 10 Mar 2018 14:52:48 +0000
Message-ID: <36756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36756
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I want to push the rest of `libcardiacarrest` switch (see #35374), but it's a mass-rebuild, so I need this.

~~I'm sure I screwed up some of the `src` hashes, because some packages switched `src` sources. Currently building the new `stdenv` to check it.~~

- [X] Conflicted `src` build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36756
base-commit: 4eec6bc9c9cafac55dbf774a2fd30da7e5a79cc4

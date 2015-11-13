From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix: ihaskell's and xmonad's dependence on haskell-ng
Date: Fri, 13 Nov 2015 18:23:02 +0000
Message-ID: <11011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11011
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

services weren't fixed by 2c296db845eef13a687ea8aae8f349592d56e45e, or at an earlier commit

these were the last remainders, as
`grep -ir haskellng .`
or
`grep -ir haskell-ng .`
didn't return anything else

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11011
base-commit: 3087ef37bb35a2382c6d70829d406ab640f54c37

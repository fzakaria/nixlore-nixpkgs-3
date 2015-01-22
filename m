From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [HaskellNG] Go back to forcing locale
Date: Thu, 22 Jan 2015 19:14:14 +0000
Message-ID: <5904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5904
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We used to force locale to UTF-8 for Haskell builds but now that we use mkDerivation, we're back to POSIX. It'd be nice to bring back the locale we're all used to considering unicode is quite prominent in Haskell community.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5904

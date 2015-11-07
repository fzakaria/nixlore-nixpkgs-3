From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ipfs: Disable building with Go 1.4
Date: Sat, 07 Nov 2015 17:42:06 +0000
Message-ID: <10868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10868
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @domenkozar pointed out, `ipfs` will not build with `Go 1.4`.
However, building with `Go 1.5` works just fine. Thanks again for the
hints Domen!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10868
base-commit: 310b7e24d24ae9eeb1c86ec8f026e1c2919195c9

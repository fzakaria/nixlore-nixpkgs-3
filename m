From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Impurity in haskell builds
Date: Tue, 02 May 2017 18:18:50 +0000
Message-ID: <25447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25447
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I wasn't able to reproduce this, but I'm guessing it has something to do with parallel builds being on... One time when building `vector-algorithms` I got:

> properties: internal error: evacuate: strange closure type 0
>     (GHC version 8.0.2 for x86_64_unknown_linux)
>     Please report this as a GHC bug:  http://www.haskell.org/ghc/reportabug

but a subsequent build succeeded.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25447

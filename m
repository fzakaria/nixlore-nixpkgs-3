From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: jailbreak = true; on haskore doesn't work
Date: Sat, 16 Aug 2014 02:55:37 +0000
Message-ID: <3621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3621
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed `haskore-0.2.0.3` was failing due to requiring `process <1.2` so I tried jailbreaking it to see if that works.

But even after jailbreaking it I get:
```
Setup: At least the following dependencies are missing:
process >=1.0 && <1.2
```
I notice that this dependency is behind a flag in the cabal file so maybe that's the cause, but this is just a guess.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3621

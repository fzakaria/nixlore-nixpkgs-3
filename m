From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haddock-library fails due to invalid cabal file?
Date: Mon, 16 Jul 2018 19:51:50 +0000
Message-ID: <43638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43638
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this when trying to build `haddock-library` on `nixpkgs-unstable` today:

```
Setup: ./haddock-library.cabal:5: Parse of field 'license-file' failed.
```

The field in question is given as:

```
license-file: LICENSE vendor/attoparsec-0.13.1.0/LICENSE
```

Pinging @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43638

From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Wed, 13 Dec 2017 10:19:41 +0000
Message-ID: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses failures found in https://github.com/NixOS/nixpkgs/pull/32112

Fixes https://github.com/NixOS/nixpkgs/issues/32082

Detailed changelog is in commits, but shortly:

- [x] fixes ghcWithPackages
- [x] hevm
- [x] elm
- [x] ghcjsHEAD 
- [x] agda-prelude 
- [x] happy on darwin
- [x] add tests

@peti I'd kindly ask you for a jobset including darwin, since I can't build all of the packages myself.

cc @nc6

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32629
base-commit: c7af2af4556f77d4a6801a77abe5fec70fd39647

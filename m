From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc build failure on staging
Date: Thu, 10 May 2018 07:52:25 +0000
Message-ID: <40279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40279
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`ghc` fails to build on staging

https://hydra.nixos.org/build/73972710

### Steps to reproduce

```sh
$ nix build -f https://github.com/NixOS/nixpkgs/archive/df062e3f7be4724973e4bcfa65e304b6a7ef746a.tar.gz ghc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40279

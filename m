From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.mathics is broken
Date: Thu, 13 Feb 2020 20:56:36 +0000
Message-ID: <80055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80055
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mathics test does not work because:

```bash
$ nix-build nixos/tests/mathics.nix
...
error: Django-2.2.10 not supported for interpreter python2.7
```

/cc @volth @benley (commit history)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80055

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix tests fails with darwin on staging-next
Date: Sat, 28 Jul 2018 08:28:58 +0000
Message-ID: <44172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44172
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
running test tests/dump-db.sh... [FAIL]
    + clearStore
    + echo 'clearing store...'
    clearing store...
    + chmod -R +w /private/tmp/nix-test/store
    chmod: cannot access '/private/tmp/nix-test/store': No such file or directory
```

https://hydra.nixos.org/build/78200134

cc @NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44172

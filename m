From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: poetry2nix.mkPoetryApplication homepage attribute is missing
Date: Wed, 20 May 2020 13:53:10 +0000
Message-ID: <88435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88435
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `homepage` attribute in the `meta` attrset in `poetry2nix.mkPoetryApplication` is missing:

```
attribute 'homepage' missing, at /nix/store/4rhbxlzypnbn1ia258czb2s806dw3xj9-source/pkgs/development/tools/poetry2nix/poetry2nix/default.nix:225:27
```

This breaks Hydra job for packages that use `mkPoetryApplication`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88435

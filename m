From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env ignores NIX_PATH and -I
Date: Sun, 03 Mar 2013 05:47:21 +0000
Message-ID: <352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env (Nix) 1.5.1`

The following does not work anymore:

```
% nix-env -iA nixos.pkgs.someattr -I dev/nixos
% NIX_PATH=dev/nixos nix-env -iA nixos.pkgs.someattr
```

In `dev/nixos` I have checkouts of `nixos` and `nixpkgs`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352

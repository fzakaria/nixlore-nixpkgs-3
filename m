From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coreutils produces executable `[`
Date: Fri, 29 Sep 2017 07:01:09 +0000
Message-ID: <29917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29917
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For https://github.com/NixOS/nixpkgs/issues/29896 I had a look in `/run/current-system/sw/bin/`
and noticed it contains
```
lrwxrwxrwx 1 root root 64 Jan  1  1970 '[' -> '/nix/store/magv1gd9rrzlrmv7cgv2nsdpj7pqqd0f-coreutils-8.28/bin/['
```
This seems wrong to me...

## Technical details

* NixOS 17.09 at d9dabb0e66c651cf5ad2dd8b15f5811afea49a0e

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29917

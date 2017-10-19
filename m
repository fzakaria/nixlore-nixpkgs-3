From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: man cmake/man ctest don't work
Date: Thu, 19 Oct 2017 03:41:04 +0000
Message-ID: <30561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30561
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have cmake installed via my configuration.nix but `man cmake` as well as `man ctest` can't be found

```
ls /nix/store/djdh51cdzzhn41g7dplrcym694v96qkz-cmake-3.9.2/share                                                                                                                                                                                                    ~
aclocal  cmake-3.9  doc
```


## Technical details
nixos-version=18.03.git.3999ff9 (Impala)
nix version: nix-env (Nix) 1.11.15
Nixpkgs version: "18.03.git.3999ff9900"
sandboxing disabled

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30561

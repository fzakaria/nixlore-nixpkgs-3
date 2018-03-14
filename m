From: "probitlabs" <probitlabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding KDE's KTouch typing tutor
Date: Wed, 14 Mar 2018 14:48:51 +0000
Message-ID: <36984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36984
X-GitHub-Login: probitlabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#  `ktouch` package

## Description
It seems like there is no `ktouch` package receipt [existing](https://nixos.org/nixos/packages.html#ktouch), even through its part of the generated [sources file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/kde/srcs.nix) and it seems like there has been a KDE4 package.

Is there an interest in maintaining a package for KDE's typing tutor?

## Reproduction
```fish
[I] ⋊> ~ sudo nix-env -i ktouch                                                                                                                                                                                                                   
error: selector 'ktouch' matches no derivations
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36984

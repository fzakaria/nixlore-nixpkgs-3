From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The Eclipse executable launcher was unable to locate its companion shared library
Date: Tue, 01 Sep 2015 08:39:45 +0000
Message-ID: <9587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9587
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed eclipse with:

```
nix-env -iA nixos.pkgs.eclipses.eclipse_sdk_45 -I nixpkgs=/home/cassou/nixpkgs -I nixos=/home/cassou/nixpkgs/nixos
```

when I launch it, I immediately get

```
The Eclipse executable launcher was unable to locate its companion shared library.
```

cc @rycee @bjornfor

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9587

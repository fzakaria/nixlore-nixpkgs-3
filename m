From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot build xmonad
Date: Wed, 19 Aug 2015 02:09:28 +0000
Message-ID: <9333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9333
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nixos-version
15.08pre67317.cdee2b7 (Dingo)
```

```
> sudo nixos-rebuild switch --upgrade
There are problems in package xmonad-0.11.1:
  dependency "containers-0.5.6.2-2de75421d746ab474b330e43191bb31b" doesn't exist
  dependency "directory-1.2.2.0-258f6e56fc0799f4b45f149644b75783" doesn't exist
  dependency "process-1.2.3.0-f0287ac288afc0705be775d1adda59ee" doesn't exist
  dependency "unix-2.7.1.0-6436007ffcf967b9823833b48295b586" doesn't exist
  dependency "utf8-string-1-f195b4fb88aecb89e1f7522e4dddefb0" doesn't exist
There are problems in package data-default-instances-containers-0.0.1:
  dependency "containers-0.5.6.2-2de75421d746ab474b330e43191bb31b" doesn't exist

The following packages are broken, either because they have a problem
listed above, or because they depend on a broken package.
xmonad-0.11.1
data-default-instances-containers-0.0.1
data-default-0.5.3
X11-1.6.1.2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9333

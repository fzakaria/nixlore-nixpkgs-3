From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Include explanation of `with pkgs;` in Section 6.1 in NixOS Manual
Date: Thu, 14 Feb 2019 21:39:19 +0000
Message-ID: <55787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55787
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There is no example of how to install packages without the `pkgs.` prefix for a package name.
Include example and explanation of `with` statement and relevant links in [NixOS Manual, Sec. 6.1](https://nixos.org/nixos/manual/index.html#sec-package-management):
```
environment.systemPackages = with pkgs; [
  firefox
  thunderbird
  #...
];
```

From issue #55623 : **Would rather not type `pkgs.` for each package I install**

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55787

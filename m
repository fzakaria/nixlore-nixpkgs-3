From: "lucasimi" <lucasimi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install dropbox due to undefined variable 'mesa' inside 'default.nix'
Date: Tue, 11 Dec 2018 23:23:09 +0000
Message-ID: <51891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51891
X-GitHub-Login: lucasimi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following error while updating the system on NixOS 18.09 

```
unpacking channels...
building Nix...
building the system configuration...
error: undefined variable 'mesa' at /nix/store/mnhlcxj8ypmags1wzjisdrqbv98rx4xk-nixos-18.09.1642.f55c7cfa940/nixos/pkgs/applications/networking/dropbox/default.nix:39:17
(use '--show-trace' to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51891

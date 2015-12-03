From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim_configurable doesn't have ``view``
Date: Thu, 03 Dec 2015 21:26:10 +0000
Message-ID: <11442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11442
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have [this vim](https://github.com/magnetophon/nixosConfig/blob/master/vim.nix) as the only vim on my system.
When I run `view`, I get:

```
The program ‘view’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.qvim
  nix-env -iA nixos.vim
  nix-env -iA nixos.vimHugeX
  nix-env -iA nixos.vimNox
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11442

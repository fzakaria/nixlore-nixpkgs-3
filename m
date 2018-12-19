From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to add dotfiles to the nix store?
Date: Wed, 19 Dec 2018 04:45:58 +0000
Message-ID: <52514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52514
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get `illegal name`:

```
nix-repl> "${./.dotfile}"
error: illegal name: '.dotfile'
```

How to do it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52514

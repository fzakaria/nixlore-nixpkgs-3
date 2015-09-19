From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env: Install-name/uninstall-name mismatch
Date: Sat, 19 Sep 2015 08:24:58 +0000
Message-ID: <9937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9937
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I really dislike that there are a lot of packages where the install name is not the same as the uninstall name:

```
nix-env -iA nixos.utillinuxCurses # installing ...
nix-env -e utillinuxCurses # nope...
nix-env -e util-linux # nope ...
nix-env -e util-linux-curses # aah, here we go
```

Why is that and is there a way to fix this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9937

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fcitx: update and add anthy addon
Date: Wed, 27 Aug 2014 09:12:23 +0000
Message-ID: <3807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3807
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may want to merge #3805 first.

launch fcitx with anthy support:

```
$ nix-env -i fcitx fcitx-anthy
$ FCITXDIR=$HOME/.nix-profile fcitx -D
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3807
base-commit: 005f78e7393b16fa0cbe53b329dad8cf2b071202

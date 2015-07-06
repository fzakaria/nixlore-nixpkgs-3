From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libeatmydata binary does not work
Date: Mon, 06 Jul 2015 14:31:09 +0000
Message-ID: <8665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8665
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce, with a fresh nixpkgs repo:

```
❯ nix-env -f nixpkgs -iA pkgs.libeatmydata                                                                           ~
replacing old ‘libeatmydata-82’
installing ‘libeatmydata-82’
building path(s) ‘/nix/store/3yad1r4aim4bnzq4778djpsfa4z4yidv-user-environment’
created 1621 symlinks in user environment
❯ eatmydata anycommand                                                                                                  ~
eatmydata error: unable to find 'eatmydata' in PATH
```

I'm not sure if the specific error is indicating some mis-setup of my PATH, but I don't know how to test that either.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8665

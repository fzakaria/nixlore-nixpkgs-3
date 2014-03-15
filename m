From: "nexxTM" <nexxTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh-newuser-install Does Not Find rm
Date: Sat, 15 Mar 2014 23:43:36 +0000
Message-ID: <1968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1968
X-GitHub-Login: nexxTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script is called for new zsh users (no `.zshrc`). At the end it seems the script deletes tmp files `rm -f $tmpfile*`. But apparently on NixOS it does not find `rm`, because I'm getting this error `zsh-newuser-install:1119: command not found: rm`. `rm` is installed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1968

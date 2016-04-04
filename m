From: "eterps" <eterps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Instructions to install in home dir result in 404 Not Found
Date: Mon, 04 Apr 2016 18:42:41 +0000
Message-ID: <14450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14450
X-GitHub-Login: eterps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://nixos.org/wiki/How_to_install_nix_in_home_(on_another_distribution) doesn't work
### Steps to reproduce

```
wget http://hydra.nixos.org/build/25489771/download/1/nix-1.10-x86_64-linux.tar.bz2
--2016-04-04 20:36:13--  http://hydra.nixos.org/build/25489771/download/1/nix-1.10-x86_64-linux.tar.bz2
Resolving hydra.nixos.org (hydra.nixos.org)... 46.4.67.10
Connecting to hydra.nixos.org (hydra.nixos.org)|46.4.67.10|:80... connected.
HTTP request sent, awaiting response... 404 Not Found
2016-04-04 20:36:13 ERROR 404: Not Found.
```

Couldn't find a directory index with correct build pacakge links.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14450

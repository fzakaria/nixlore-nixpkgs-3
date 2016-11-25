From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong quoting
Date: Fri, 25 Nov 2016 13:56:39 +0000
Message-ID: <20713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20713
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In many files $HOME is referenced, instead of "$HOME". Here is an example:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L85-L86

It is perfectly possible to have a home dir like '/;rm -r -f /'

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20713

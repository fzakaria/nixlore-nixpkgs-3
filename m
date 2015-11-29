From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ark can't find tar #nixos
Date: Sun, 29 Nov 2015 13:18:16 +0000
Message-ID: <11343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11343
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed the gnutar archiving program and ark-15.04.3 in #nixos 15.09.706.45128de (Dingo). It is not possible to select tar as a filetype for unarchiving.

The tar binary is in my path.
[wvhulle@nord:~]$ which tar
/nix/var/nix/profiles/default/bin/tar

Ark can find most other formats as rar, 7z, and so on.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11343

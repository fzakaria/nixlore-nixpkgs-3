From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autofs documentation incorrect
Date: Fri, 07 Jul 2017 09:43:10 +0000
Message-ID: <27202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27202
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://github.com/NixOS/nixos/blob/master/modules/services/misc/autofs.nix#L61 claims it writes to a file, while in fact it writes to systemd's journal.

Version: master 

@abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27202

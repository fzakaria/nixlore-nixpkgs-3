From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Munge changes permissions of password file to 700
Date: Wed, 30 Jan 2019 15:54:01 +0000
Message-ID: <54947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54947
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The munge module in nixos sets the permissions of the munge key to 700. Is this correct? the documentation on munge says to make it 0400. https://github.com/dun/munge/wiki/Installation-Guide#creating-a-secret-key

https://github.com/NixOS/nixpkgs/blob/0a5b4fda631ff1a950a0fc47c9ceab5c0da808c2/nixos/modules/services/security/munge.nix#L53

CC @markuskowa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54947

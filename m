From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tigervnc doesn't build, claiming to not find wrapProgram
Date: Thu, 17 May 2018 10:33:09 +0000
Message-ID: <40654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40654
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As of current unstable, tigervnc doesn't build: https://hydra.nixos.org/build/74188029/nixlog/1/tail
This has been a problem for several days.

I can't really make sense of this failure, especially because of the following two peculiarities:

1. The error message states that the basic Nix helper `wrapProgram` couldn't be found.
2. There have been no changes to tigervnc's [default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/tigervnc/default.nix) for several months.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40654

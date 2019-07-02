From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: builds started failing on Hydra's new hash-named x86 machines
Date: Tue, 02 Jul 2019 09:59:16 +0000
Message-ID: <64126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64126
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple days ago, i686 nixos tests started failing consistently, e.g. https://hydra.nixos.org/build/95616203  I can't reproduce the problem locally, and apparently there's something different about those hash-named build machines (which might have been added or at least changed around that time, too).

i686 tests aren't too important nowadays, I suppose, but we could at least do something simple, e.g. remove the i686 platform tag from these machines.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64126

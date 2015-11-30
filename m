From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox/thunderbird: no applications are offered to open downloaded files
Date: Mon, 30 Nov 2015 07:47:34 +0000
Message-ID: <11355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11355
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, if I download a .pdf file or want to open a .pdf attachment out of thunderbird, no application is available per default. I have to browse the executables and set it to something like /run/current-system/sw/bin/evince the first time I want to open a .pdf attachement (similarly with firefox). Ideally, the default applications should somehow be configurable from nix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11355

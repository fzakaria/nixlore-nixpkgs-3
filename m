From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: have dynamic linker warn when loading library outside of nix store
Date: Tue, 11 Feb 2014 19:23:15 +0000
Message-ID: <1731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1731
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have glibc's dynamic linker throw a warning to stderr when it resolved symbols from shared objections outside the nix store. 

This would help debug issues where LD_LIBRARY_PATH or LD_PRELOAD injects impurities.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1731

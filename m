From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document OpenJDK bootstrapping process
Date: Tue, 08 Dec 2015 02:58:41 +0000
Message-ID: <11545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11545
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like Darwin is currently special-cased and locked at OpenJDK 7 (with a binary package). There's a make-bootstrap.nix with no comments and the existing bootstrap.nix only supports Linux.

I'd like to get proper OpenJDK support for Darwin, but am not sure how to do it properly.

cc @shlevy and @wkennington who have dealt with it before.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11545

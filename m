From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update boehm-gc to 7.6
Date: Sun, 27 Nov 2016 17:28:57 +0000
Message-ID: <20753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20753
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Currently there is a patch applies to boehm-gc when building on cygwin:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/boehm-gc/cygwin.patch

It would be nice if we can update boehm-gc to 7.6 without breaking it on cygwin, but I have no idea how to do this.
cc @garbas 

Thank you.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20753

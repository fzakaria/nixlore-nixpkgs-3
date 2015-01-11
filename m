From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdepim requires gnupg at runtime
Date: Sun, 11 Jan 2015 15:28:22 +0000
Message-ID: <5709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5709
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If gnupg is not installed, kmail will crash when viewing a mail with a pgp signature.
This can be confirmed with

kmail --view $PWD/mailwithpgpsignature

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5709

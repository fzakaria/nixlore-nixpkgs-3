From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GnuPG 2 compatability issue
Date: Wed, 23 Dec 2015 21:12:16 +0000
Message-ID: <11912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11912
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GnuPG version 2 package comes with gpgkey2ssh however it looks for an executable in path called gpg where as in the GnuPG version 2 package this is gpg2.

This can be resolved by installing the gnupg1compat package but without that, by default, it is broken.

Not a major issue but it's something.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11912

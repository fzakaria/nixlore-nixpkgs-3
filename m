From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vsftpd: Add possibility to specify path to RSA key file
Date: Wed, 09 Mar 2016 02:10:24 +0000
Message-ID: <13777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13777
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just a tiny change to allow specifying the path to a private key file, which can be used when `pkgs.vsftpd.sslEnable` is true.  I found that I couldn't start the service with only the certificate file, (even if the certificate and key were concatenated) and that option `rsa_private_key_file` was required.

Not sure who the maintainer of this is, sorry!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13777
base-commit: e3ae435aad201ed5a4e0de551f20a77582a550e3

From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] kerberos in openssh
Date: Sat, 15 Jun 2013 07:10:48 +0000
Message-ID: <627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/627
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added kerberos authentification and ticket forwarding support. 

I make a package names openssh-version-krb5 appear to make this option visible to
nix-env -qa '*'

---
GitHub: https://github.com/NixOS/nixpkgs/pull/627
base-commit: 74d7c12e3a55a4b87b8840ac44303933007f9aee

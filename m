From: "samsonan-it" <samsonan-it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docbook_xsl: path URL is no longer valid
Date: Fri, 26 Apr 2019 10:28:35 +0000
Message-ID: <60259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60259
X-GitHub-Login: samsonan-it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

docbook_xsl patch URL at
pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
is no longer valid:
The requested URL https://src.fedoraproject.org/cgit/rpms/docbook-style-xsl.git/plain/docbook-style-xsl-non-recursive-string-subst.patch?id=bf9e5d16fd was not found on server.

Alternative locations are, for example:
https://src.fedoraproject.org/rpms/docbook-style-xsl/raw/master/f/docbook-style-xsl-non-recursive-string-subst.patch
or
https://gitweb.gentoo.org/repo/gentoo.git/plain/app-text/docbook-xsl-stylesheets/files/nonrecursive-string-subst.patch
But they have differnet hashes and have to be double checked.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60259

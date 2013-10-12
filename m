From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/docbook-xsl: update to 1.78.1
Date: Sat, 12 Oct 2013 16:54:40 +0000
Message-ID: <1069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1069
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need this update, so i can enable optional python support in systemd, because without this update systemd build (with enabled python support) fails with infinite recursion while doing xslt transformations using this lib.

This requires rebuild of a lot of packages!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1069
base-commit: d8b0c942a1ec2101e0b74044aea01c9b281dce03

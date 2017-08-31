From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/calibre-server: fix ExecStart call
Date: Thu, 31 Aug 2017 04:18:23 +0000
Message-ID: <28783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28783
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

calibre-server changed the way you specify the library from using
--with-library to just allowing the directory to be specified. See
https://manual.calibre-ebook.com/generated/en/calibre-server.html for
details.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28783
base-commit: a2de9c334a5901f57ae41aa134d9fbd83b802fb8

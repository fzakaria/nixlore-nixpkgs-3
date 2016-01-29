From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gobject-introspection wants to use darwin host otool instead of our stdenv one
Date: Fri, 29 Jan 2016 14:48:55 +0000
Message-ID: <12670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12670
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It then fails on machines without command-line tools or Xcode installed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12670

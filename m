From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can we get rid of qt4?
Date: Sat, 15 Sep 2018 20:35:42 +0000
Message-ID: <46719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46719
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses a deprecated API in CoreFoundation on Darwin in a nontrivial way and I'd rather not jump through a bunch of hoops to support ancient code when QT5 has been out for over half a decade now 😄

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46719

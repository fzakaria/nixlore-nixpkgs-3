From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice build failure
Date: Mon, 21 Jan 2019 19:23:48 +0000
Message-ID: <54436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54436
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/87671155
https://hydra.nixos.org/build/87573744

This is causing autoupdates to try and build libreoffice locally on 18.09 (argh).

(The HSQLDB segfault in the logs is interesting w.r.t. https://github.com/NixOS/nixpkgs/issues/54100, although that issue relates to ODBC I had issues getting HSQLDB working too.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54436

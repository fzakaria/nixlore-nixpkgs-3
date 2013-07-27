From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boost 1.53 multithreaded
Date: Sat, 27 Jul 2013 16:05:21 +0000
Message-ID: <784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/784
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would seem that the packaged boost libraries are not multithreaded as the files don't have the appended 'mt'.

How does one get the multithreaded version of boost 1.53? Is there a parameter I need to pass into `nix-env` if so what is it?

Also I need to get `--with-c++11` support.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/784

From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add communi IRC client
Date: Sun, 10 Jan 2016 11:15:39 +0000
Message-ID: <12296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12296
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds libcommuni as well as the communi desktop IRC client. The configure script might look a bit curious but that is how it is actually supposed to be done:

https://github.com/communi/communi-desktop/wiki/How-to-build-communi-in-its-own-directory

I have decided to use the latest git commits as versions instead of stable releases. The official guide does only show how to install communi from its master branch. I guess that is because there isn't much release management going on—there have only been 4 release since 2008.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12296
base-commit: 9ff5057b3e3f283dfaeba9a264a3142ba00b6442

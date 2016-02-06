From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evolution-ews missing, needed for exchange support
Date: Sat, 06 Feb 2016 15:58:40 +0000
Message-ID: <12847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12847
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a working nix expression for `evolution-ews` in https://github.com/jerith666/nixpkgs/tree/evolution-ews, however:
- I had to patch it to prevent it from trying to install its libs into the `evolution` and `evolution-data-server` directories under `/nix/store`
- Because of that (presumably), when I run evolution, it doesn't offer "Exchange" as a server type.

I'm hoping for some guidance from the gnome maintainers, @jgeerds and @lethalman, about how to get this working.  Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12847

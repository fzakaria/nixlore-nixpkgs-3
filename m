From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use proper SDK and command-line tools on OS X 10.11
Date: Sat, 12 Sep 2015 02:13:24 +0000
Message-ID: <9809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9809
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages do not compile on OS X 10.11 (e.g., #9329). I believe this is because the 10.9 SDK and command-line tools no longer work reliably on 10.11. Replacing the 10.9 SDK and command-line tools with the 10.11 versions fixes the problem in my environment.

I don't know Nix well enough to provide a pull request for a proper fix that works for 10.11 and earlier versions, but for someone more knowledgeable, I believe the relevant Software Update catalog for the 10.11 tools is here:

https://swscan.apple.com/content/catalogs/others/index-10.11-1.sucatalog

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9809

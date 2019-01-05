From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3 loses contents of "default" profile again
Date: Sat, 05 Jan 2019 13:10:10 +0000
Message-ID: <53448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53448
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent versions of Nixpkgs show a regression of https://github.com/NixOS/nixpkgs/issues/48255. Version 47f008676fe  works fine, but in 201d739b0ff gnome3 loses its environment after logging out once. The second time I log in, all the contents from the default profile is gone. https://github.com/NixOS/nixpkgs/pull/48517 used to remedy that issue, but apparently that fix has been lost / broken recently.

Ping @hedning

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53448

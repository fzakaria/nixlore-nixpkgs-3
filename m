From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UT2004 is limited to i686
Date: Fri, 02 Sep 2016 10:40:06 +0000
Message-ID: <18213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18213
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the [expression for the UT2004 demo](https://github.com/NixOS/nixpkgs/blob/88c9f8b574ead01e32c5ee5228679723343cd52c/pkgs/games/ut2004demo/default.nix#L30), `ut2004demo` can only be installed on 32-bits systems. Is this still correct? It's a rather old expression, and given that other 32-bits software can be installed on 64-bits NixOS just fine, I'm not sure whether this needs to be changed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18213

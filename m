From: "PyroLagus" <PyroLagus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clean up or refactor all-packages.nix
Date: Sun, 17 May 2015 04:01:27 +0000
Message-ID: <7866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7866
X-GitHub-Login: PyroLagus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out there were sections for different types of software in all-packages.nix, but nobody seems to know that either. Lots of packages are just all over. This really has to be either cleaned up, or the sections have to be split into multiple files. In my opinion splitting is the better option, but I'm not sure how to do it or if it is even possible/desirable. If cleaning is the only option then I can do that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7866

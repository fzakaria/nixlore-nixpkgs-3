From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos docs: syntax highlight
Date: Thu, 05 Apr 2018 11:58:28 +0000
Message-ID: <38461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38461
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - Rectifies diverging CSS by combining
   nixos/nixpkgs docs CSS
 - Moves our custom Highlight.js loader in to
   the hljs package
 - Switches the nixos docs to use SVG
   callouts too


Tested that the nixos homepage generates the right thing, it does.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38461
base-commit: 35730455413fd0cd71d879ab9fd82f78f8e3f497

From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pandoc + LaTeX? Compose/sequence derivations?
Date: Sat, 03 Dec 2016 23:19:32 +0000
Message-ID: <20887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20887
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to build a derivation that runs Pandoc to convert my markdown file into a .tex file, and then uses the outputted .tex file as the input to `pkgs.texFunctions.runLaTeX`. Is this possible?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20887

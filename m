From: "barrucadu" <barrucadu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document updating the packages in TeXLive
Date: Mon, 07 Mar 2016 13:42:54 +0000
Message-ID: <13736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13736
X-GitHub-Login: barrucadu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both moderncv and fontawesome in the new texlive set-up are from 2013, but they both had updates last year. I tried to fix this myself, but I'm not sure how to generate the files in `pkgs/tools/typesetting/tex/texlive-new` correctly.

I was able to produce a `pkgs.nix` (although `tl2nix.sed` wasn't enough, I then had to use `grep` to filter out a load of lines it didn't handle), but I'm at a loss for how to use `fixHashes.sh`.

Could the process be documented somewhere? It would make it easier for the packages to be kept up-to-date.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13736

From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need to generate a 'dir' file for Texinfo manuals
Date: Sat, 21 Jun 2014 04:46:29 +0000
Message-ID: <3030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3030
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of packages put an Info manual in share/info, but no `dir` file is generated to reflect this.  Does Nix have a way of creating a dummy derivation on the fly, containing just that file, generated from whatever manuals are visible from that environment?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3030
